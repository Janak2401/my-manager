import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/backup_store.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';

void main() {
  final today = Day(2026, 12, 25);
  final now = DateTime(2026, 12, 25, 15, 30);
  late Directory folder;
  late AppDatabase db;
  late BackupStore backups;

  BackupStore storeFor(AppDatabase database) =>
      BackupStore(database, workFolder: folder, safeFolder: folder);

  setUp(() {
    folder = Directory.systemTemp.createTempSync('my_manager_test');
    db = AppDatabase(NativeDatabase.memory());
    backups = storeFor(db);
  });
  tearDown(() async {
    await db.close();
    folder.deleteSync(recursive: true);
  });

  Future<int> add(AppDatabase database, String name) async {
    final store = SubscriptionStore(database);
    final id = await store.add(
      SubscriptionDraft(
        name: name,
        cycle: BillingCycle.monthly,
        nextDate: Day(2026, 12, 20),
        autoRenew: false,
        price: 2000,
        currency: 'USD',
        rate: 85.5,
        categoryId: 1,
        paymentMethodId: 2,
        flairIds: const {1, 3},
        reminderDays: const {0, 3},
        notes: 'Shared, 50% off',
      ),
      today: today,
    );
    await store.confirmRenewal(id, due: Day(2026, 12, 20));
    return id;
  }

  /// Every row of every table, as text.
  Future<Map<String, List<String>>> everything(AppDatabase database) async => {
    for (final table in database.allTables)
      table.actualTableName: [
        for (final row in await database.select(table).get()) '$row',
      ]..sort(),
  };

  Matcher failsWith(BackupProblem problem) => throwsA(
    isA<BackupException>().having((e) => e.problem, 'problem', problem),
  );

  test('a fresh install gets back every row', () async {
    await add(db, 'Netflix');
    await add(db, 'Prime');
    await db
        .update(db.settings)
        .write(
          const SettingsCompanion(
            theme: Value('dark'),
            reminderMinute: Value(600),
          ),
        );
    final bytes = await backups.create(now);
    await backups.markSaved(now);
    final original = await everything(db);

    final fresh = AppDatabase(NativeDatabase.memory());
    addTearDown(fresh.close);
    final store = storeFor(fresh);
    final backup = await store.read(bytes);
    expect(
      (backup.savedAt, backup.subscriptions, backup.payments),
      (now, 2, 2),
    );
    await store.restore(backup);
    expect(await everything(fresh), original);
  });

  test('restoring replaces, and can be undone', () async {
    await add(db, 'Old');
    final bytes = await backups.create(now);
    await SubscriptionStore(db).delete(1);
    await add(db, 'New');
    final before = await everything(db);
    expect(backups.canUndoRestore, isFalse);

    await backups.restore(await backups.read(bytes));
    expect((await db.select(db.subscriptions).getSingle()).name, 'Old');

    expect(backups.canUndoRestore, isTrue);
    await backups.restore(await backups.readBeforeRestore());
    expect(await everything(db), before);
  });

  test('making a backup does not count until it is saved', () async {
    await backups.create(now);
    expect((await db.select(db.settings).getSingle()).lastBackupAt, isNull);
  });

  test('refuses files that are not a backup', () async {
    final other = File('${folder.path}/other.db');
    final otherDb = AppDatabase(NativeDatabase(other));
    await otherDb.select(otherDb.settings).get();
    await otherDb.close();

    for (final bytes in [
      Uint8List(0),
      Uint8List.fromList('Just some text'.codeUnits),
      Uint8List(5000),
      other.readAsBytesSync(),
    ]) {
      await expectLater(
        backups.read(bytes),
        failsWith(BackupProblem.notABackup),
      );
    }
  });

  test('refuses a damaged or cut off backup', () async {
    await add(db, 'Netflix');
    final bytes = await backups.create(now);
    final broken = Uint8List.fromList(bytes)
      ..fillRange(4096, bytes.length - 4096, 0x41);
    for (final bad in [broken, bytes.sublist(0, bytes.length ~/ 2)]) {
      await expectLater(backups.read(bad), failsWith(BackupProblem.notABackup));
    }
  });

  test('refuses a backup from a newer version of the app', () async {
    final bytes = await backups.create(now);
    ByteData.sublistView(bytes).setUint32(60, db.schemaVersion + 1);
    await expectLater(
      backups.read(bytes),
      failsWith(BackupProblem.newerVersion),
    );
  });

  test('refuses a billing cycle that would never move on', () async {
    await add(db, 'Netflix');
    await db
        .update(db.subscriptions)
        .write(const SubscriptionsCompanion(cycleCount: Value(0)));
    await expectLater(
      backups.read(await backups.create(now)),
      failsWith(BackupProblem.notABackup),
    );
  });

  test('a restore that fails halfway changes nothing', () async {
    await add(db, 'Old');
    final backup = await backups.read(await backups.create(now));
    await add(db, 'New');
    final before = await everything(db);
    await db.customStatement(
      'CREATE TRIGGER fail BEFORE INSERT ON payments '
      "BEGIN SELECT RAISE(ABORT, 'no'); END",
    );
    await expectLater(backups.restore(backup), throwsA(anything));
    expect(await everything(db), before);
  });

  test('leaves no working files behind', () async {
    await backups.read(await backups.create(now));
    expect(folder.listSync(), isEmpty);
  });
}
