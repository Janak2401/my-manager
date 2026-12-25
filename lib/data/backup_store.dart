import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'database.dart';

/// Why a chosen file cannot be restored.
enum BackupProblem { notABackup, newerVersion }

class BackupException implements Exception {
  const BackupException(this.problem);

  final BackupProblem problem;
}

/// A backup that has been read and checked, ready to restore.
class Backup {
  Backup._(this._rows, this.savedAt, this.subscriptions, this.payments);

  final Map<String, List<Insertable<Object>>> _rows;

  /// Null for the copy kept before a restore, if there was never a backup.
  final DateTime? savedAt;
  final int subscriptions;
  final int payments;
}

/// Makes and restores backups. A backup is a complete copy of the database.
///
/// Files are small, so they are read and written in one go.
class BackupStore {
  BackupStore(this._db, {required this.workFolder, required this.safeFolder}) {
    // A backup is opened as a second database, next to the live one.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  }

  final AppDatabase _db;

  /// For files that are deleted again straight away.
  final Directory workFolder;

  /// Keeps the copy made before a restore.
  final Directory safeFolder;

  /// "MyMg" in the header marks a database file as ours.
  static const _appMark = 0x4D794D67;

  File get _beforeRestore => File('${safeFolder.path}/before_restore.db');

  bool get canUndoRestore => _beforeRestore.existsSync();

  /// A copy of everything, dated [now].
  Future<Uint8List> create(DateTime now) => _copy(savedAt: now);

  /// Call once the file is safely stored.
  Future<void> markSaved(DateTime now) => _db
      .update(_db.settings)
      .write(SettingsCompanion(lastBackupAt: Value(now)));

  Future<Uint8List> _copy({DateTime? savedAt}) => _withFile((file) async {
    await _db.customStatement('VACUUM INTO ?', [file.path]);
    final copy = AppDatabase(NativeDatabase(file));
    try {
      await copy.customStatement('PRAGMA application_id = $_appMark');
      if (savedAt != null) {
        await copy
            .update(copy.settings)
            .write(SettingsCompanion(lastBackupAt: Value(savedAt)));
      }
    } finally {
      await copy.close();
    }
    return file.readAsBytesSync();
  });

  /// Checks and reads a backup, upgrading one from an older version of the
  /// app. Throws a [BackupException] if it cannot be used.
  Future<Backup> read(Uint8List bytes) async {
    final header = ByteData.sublistView(bytes);
    if (bytes.length < 100 || header.getUint32(68) != _appMark) {
      throw const BackupException(BackupProblem.notABackup);
    }
    final version = header.getUint32(60);
    if (version > _db.schemaVersion) {
      throw const BackupException(BackupProblem.newerVersion);
    }
    if (version < 1) throw const BackupException(BackupProblem.notABackup);

    try {
      return await _withFile((file) async {
        file.writeAsBytesSync(bytes, flush: true);
        final source = AppDatabase(NativeDatabase(file));
        try {
          return await _readAll(source);
        } finally {
          await source.close();
        }
      });
    } on FileSystemException {
      rethrow;
    } catch (_) {
      throw const BackupException(BackupProblem.notABackup);
    }
  }

  Future<Backup> _readAll(AppDatabase source) async {
    final check = await source.customSelect('PRAGMA integrity_check').get();
    if (check.first.data.values.first != 'ok') {
      throw const FormatException('Damaged file');
    }
    // The app relies on one settings row and on cycles that move forward.
    final settings = await source.select(source.settings).getSingle();
    final subscriptions = await source.select(source.subscriptions).get();
    if (subscriptions.any((s) => s.cycleCount < 1)) {
      throw const FormatException('Impossible billing cycle');
    }
    return Backup._(
      {
        for (final table in source.allTables)
          table.actualTableName: [
            for (final row in await source.select(table).get())
              row as Insertable<Object>,
          ],
      },
      settings.lastBackupAt,
      subscriptions.length,
      await source.payments.count().getSingle(),
    );
  }

  /// The data from before the last restore.
  Future<Backup> readBeforeRestore() => read(_beforeRestore.readAsBytesSync());

  /// Keeps a copy of the current data, then replaces all of it with [backup].
  /// If anything fails, the current data stays as it is.
  Future<void> restore(Backup backup) async {
    final current = await _copy();
    // Written next to it first, so a full phone cannot ruin the older copy.
    File('${_beforeRestore.path}.new')
      ..writeAsBytesSync(current, flush: true)
      ..renameSync(_beforeRestore.path);

    await _db.transaction(() async {
      // Rows point at each other, so check the links once all are in.
      await _db.customStatement('PRAGMA defer_foreign_keys = ON');
      for (final table in _db.allTables) {
        await _db.delete(table).go();
      }
      await _db.batch((b) {
        for (final TableInfo<Table, Object?> table in _db.allTables) {
          b.insertAll<Table, Object?>(
            table,
            backup._rows[table.actualTableName]!,
          );
        }
      });
    });
  }

  Future<T> _withFile<T>(Future<T> Function(File file) action) async {
    final folder = workFolder.createTempSync('backup');
    try {
      return await action(File('${folder.path}/copy.db'));
    } finally {
      folder.deleteSync(recursive: true);
    }
  }
}
