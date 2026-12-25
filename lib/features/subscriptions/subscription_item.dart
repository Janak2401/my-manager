import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database.dart';
import '../../data/lists_store.dart';
import '../../data/providers.dart';

/// A subscription together with the list entries it uses.
class SubscriptionItem {
  const SubscriptionItem(
    this.data, {
    this.category,
    this.paymentMethod,
    this.flairs = const [],
    this.reminderDays = const [],
  });

  final Subscription data;
  final ListEntry? category;
  final ListEntry? paymentMethod;
  final List<ListEntry> flairs;

  /// Days before, largest first.
  final List<int> reminderDays;
}

final _rowsProvider = StreamProvider<List<Subscription>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.subscriptions).watch();
});

final _flairLinksProvider = StreamProvider<List<SubscriptionFlair>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.subscriptionFlairs).watch();
});

final _remindersProvider = StreamProvider<List<SubscriptionReminder>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.subscriptionReminders,
  )..orderBy([(r) => OrderingTerm.desc(r.daysBefore)])).watch();
});

final subscriptionItemsProvider = Provider<AsyncValue<List<SubscriptionItem>>>((
  ref,
) {
  final rows = ref.watch(_rowsProvider);
  final links = ref.watch(_flairLinksProvider);
  final reminders = ref.watch(_remindersProvider);
  final lists = {
    for (final kind in ListKind.values)
      kind: ref.watch(listEntriesProvider(kind)),
  };
  for (final part in [rows, links, reminders, ...lists.values]) {
    if (part.hasValue) continue;
    return part.hasError
        ? AsyncError(part.error!, part.stackTrace!)
        : const AsyncLoading();
  }

  ListEntry? find(ListKind kind, int? id) =>
      lists[kind]!.requireValue.where((e) => e.id == id).firstOrNull;

  return AsyncData([
    for (final row in rows.requireValue)
      SubscriptionItem(
        row,
        category: find(ListKind.category, row.categoryId),
        paymentMethod: find(ListKind.paymentMethod, row.paymentMethodId),
        flairs: [
          for (final flair in lists[ListKind.flair]!.requireValue)
            if (links.requireValue.any(
              (l) => l.subscriptionId == row.id && l.flairId == flair.id,
            ))
              flair,
        ],
        reminderDays: [
          for (final reminder in reminders.requireValue)
            if (reminder.subscriptionId == row.id) reminder.daysBefore,
        ],
      ),
  ]);
});

final allPaymentsProvider = StreamProvider<List<Payment>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.payments).watch();
});

/// Newest first.
final paymentsProvider = StreamProvider.family<List<Payment>, int>((ref, id) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.payments)
        ..where((p) => p.subscriptionId.equals(id))
        ..orderBy([(p) => OrderingTerm.desc(p.date)]))
      .watch();
});

/// Newest first.
final priceChangesProvider = StreamProvider.family<List<PriceChange>, int>((
  ref,
  id,
) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.priceChanges)
        ..where((p) => p.subscriptionId.equals(id))
        ..orderBy([(p) => OrderingTerm.desc(p.startDate)]))
      .watch();
});
