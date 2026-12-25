import 'package:drift/drift.dart';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
  ThemeMode get themeMode => ThemeMode.values.asNameMap()[theme]!;
}

Future<void> saveThemeMode(AppDatabase database, ThemeMode mode) => database
    .update(database.settings)
    .write(SettingsCompanion(theme: Value(mode.name)));
