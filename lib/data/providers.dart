import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/day.dart';
import '../core/day_format.dart';
import '../core/theme.dart';
import 'database.dart';
import 'lists_store.dart';
import 'subscription_store.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final subscriptionStoreProvider = Provider<SubscriptionStore>(
  (ref) => SubscriptionStore(ref.watch(databaseProvider)),
);

final listsStoreProvider = Provider<ListsStore>(
  (ref) => ListsStore(ref.watch(databaseProvider)),
);

final listEntriesProvider = StreamProvider.family<List<ListEntry>, ListKind>(
  (ref, kind) => ref.watch(listsStoreProvider).watch(kind),
);

final settingsProvider = StreamProvider<AppSettings>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.settings).watchSingle();
});

extension ThemeSetting on AppSettings {
  AppTheme get appTheme => AppTheme.values.byName(theme);
}

Future<void> saveTheme(AppDatabase database, AppTheme theme) => database
    .update(database.settings)
    .write(SettingsCompanion(theme: Value(theme.name)));

/// How dates are written, as picked in Settings.
final dayFormatProvider = Provider<DayFormat>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.value?.dateFormat)) ??
      DayFormat.dayFirst,
);

Future<void> saveDayFormat(AppDatabase database, DayFormat format) => database
    .update(database.settings)
    .write(SettingsCompanion(dateFormat: Value(format)));

/// Today's date. It is refreshed whenever the app comes back to the front.
final todayProvider = NotifierProvider<TodayNotifier, Day>(TodayNotifier.new);

class TodayNotifier extends Notifier<Day> {
  @override
  Day build() => Day.today();

  void refresh() => state = Day.today();
}
