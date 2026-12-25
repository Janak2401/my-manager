import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:manager/app.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/backup_store.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/providers.dart';
import 'package:manager/features/backup/backup_files.dart';
import 'package:manager/features/reminders/reminder_plan.dart';
import 'package:manager/features/reminders/reminder_service.dart';

/// An empty database that lives only as long as the test.
AppDatabase memoryDatabase() => AppDatabase(
  DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true),
);

/// The whole app on [database], as if it were [today].
Widget testApp(
  AppDatabase database, {
  Day? today,
  FakeReminders? reminders,
  BackupStore? backups,
  BackupFiles? files,
}) => ProviderScope(
  overrides: [
    databaseProvider.overrideWithValue(database),
    reminderServiceProvider.overrideWithValue(reminders ?? FakeReminders()),
    if (backups != null) backupStoreProvider.overrideWith((ref) => backups),
    if (files != null) backupFilesProvider.overrideWithValue(files),
    if (today != null) todayProvider.overrideWith(() => _FixedToday(today)),
  ],
  child: const ManagerApp(),
);

class _FixedToday extends TodayNotifier {
  _FixedToday(this._day);

  final Day _day;

  @override
  Day build() => _day;
}

/// Stands in for the phone's notifications.
class FakeReminders implements ReminderService {
  FakeReminders({this.allowed = true, this.grants = true});

  bool allowed;

  /// What the person answers when asked.
  final bool grants;
  int asked = 0;
  int openedSettings = 0;
  List<Reminder> waiting = const [];

  @override
  Future<bool> isAllowed() async => allowed;

  @override
  Future<bool> askPermission() async {
    asked++;
    return allowed = allowed || grants;
  }

  @override
  Future<void> openPhoneSettings() async => openedSettings++;

  @override
  Future<void> replaceAll(List<Reminder> reminders) async =>
      waiting = reminders;
}
