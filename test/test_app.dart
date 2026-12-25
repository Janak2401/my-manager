import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:manager/app.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/providers.dart';

/// An empty database that lives only as long as the test.
AppDatabase memoryDatabase() => AppDatabase(
  DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true),
);

/// The whole app on [database], as if it were [today].
Widget testApp(AppDatabase database, {Day? today}) => ProviderScope(
  overrides: [
    databaseProvider.overrideWithValue(database),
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
