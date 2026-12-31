import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/day.dart';
import '../../data/backup_store.dart';
import '../../data/providers.dart';

/// Year first whatever the date format setting, so files sort by date. Test
/// builds are marked, so their data is not restored into the real app.
String backupName(Day day, {bool dev = !kReleaseMode}) =>
    'my-mng-${dev ? 'dev-' : ''}bkp $day.db';

/// The phone's own screens for saving, sharing and choosing a file.
abstract interface class BackupFiles {
  /// Returns false if it was closed without saving.
  Future<bool> save(String name, Uint8List bytes);

  /// Returns false if no app was chosen.
  Future<bool> share(String name, Uint8List bytes);

  /// Returns null if nothing was chosen.
  Future<Uint8List?> choose();
}

final backupFilesProvider = Provider<BackupFiles>((ref) => PhoneFiles());

final backupStoreProvider = FutureProvider<BackupStore>(
  (ref) async => BackupStore(
    ref.watch(databaseProvider),
    workFolder: await getTemporaryDirectory(),
    safeFolder: await getApplicationSupportDirectory(),
  ),
);

class PhoneFiles implements BackupFiles {
  static const _type = 'application/octet-stream';

  /// Far above any real backup. Stops a video picked by mistake from filling
  /// the memory.
  static const _maxBytes = 100 * 1024 * 1024;

  @override
  Future<bool> save(String name, Uint8List bytes) async =>
      await FilePicker.saveFile(
        fileName: name,
        bytes: bytes,
        mimeType: _type,
      ) !=
      null;

  @override
  Future<bool> share(String name, Uint8List bytes) async {
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [XFile.fromData(bytes, mimeType: _type)],
        fileNameOverrides: [name],
      ),
    );
    return result.status == ShareResultStatus.success;
  }

  @override
  Future<Uint8List?> choose() async {
    final file = await FilePicker.pickFile();
    if (file == null) return null;
    if ((await file.length() ?? 0) > _maxBytes) {
      throw const BackupException(BackupProblem.notABackup);
    }
    return file.readAsBytes();
  }
}
