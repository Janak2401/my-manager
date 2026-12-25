import 'package:drift/drift.dart';

import 'database.dart';

enum ListKind { category, flair, paymentMethod }

/// One category, flair or payment method, in a shape all three screens share.
class ListEntry {
  const ListEntry({
    this.id,
    required this.name,
    this.color,
    this.icon,
    this.inSubscriptions = true,
    this.inExpenses = true,
    this.inBudget = true,
    this.archived = false,
    this.usedBy = 0,
  });

  /// Null until it is saved.
  final int? id;
  final String name;

  /// Categories and flairs only.
  final int? color;

  /// Categories only.
  final String? icon;
  final bool inSubscriptions;
  final bool inExpenses;
  final bool inBudget;
  final bool archived;

  /// How many subscriptions use it.
  final int usedBy;
}

class DuplicateNameException implements Exception {
  const DuplicateNameException(this.name);

  final String name;
}

/// Reads and changes the lists that every module shares.
class ListsStore {
  ListsStore(this._db);

  final AppDatabase _db;

  /// Entries by name, with archived ones last.
  Stream<List<ListEntry>> watch(ListKind kind) {
    final (TableInfo table, String uses) = switch (kind) {
      ListKind.category => (
        _db.categories,
        'SELECT COUNT(*) FROM subscriptions WHERE category_id = t.id',
      ),
      ListKind.flair => (
        _db.flairs,
        'SELECT COUNT(*) FROM subscription_flairs WHERE flair_id = t.id',
      ),
      ListKind.paymentMethod => (
        _db.paymentMethods,
        'SELECT COUNT(*) FROM subscriptions WHERE payment_method_id = t.id',
      ),
    };
    return _db
        .customSelect(
          'SELECT t.*, ($uses) AS used_by FROM ${table.actualTableName} t '
          'ORDER BY t.archived, t.name COLLATE NOCASE',
          readsFrom: {table, _db.subscriptions, _db.subscriptionFlairs},
        )
        .watch()
        .map((rows) => [for (final row in rows) _entry(kind, row)]);
  }

  ListEntry _entry(ListKind kind, QueryRow row) {
    final isCategory = kind == ListKind.category;
    return ListEntry(
      id: row.read<int>('id'),
      name: row.read<String>('name'),
      color: kind == ListKind.paymentMethod ? null : row.read<int>('color'),
      icon: isCategory ? row.read<String>('icon') : null,
      inSubscriptions: !isCategory || row.read<bool>('in_subscriptions'),
      inExpenses: !isCategory || row.read<bool>('in_expenses'),
      inBudget: !isCategory || row.read<bool>('in_budget'),
      archived: row.read<bool>('archived'),
      usedBy: row.read<int>('used_by'),
    );
  }

  /// Adds [entry], or updates it if it has an id.
  ///
  /// Throws [DuplicateNameException] if the list already has that name.
  Future<void> save(ListKind kind, ListEntry entry) =>
      _db.transaction(() async {
        final name = entry.name.trim();
        for (final other in await watch(kind).first) {
          if (other.id != entry.id &&
              other.name.toLowerCase() == name.toLowerCase()) {
            throw DuplicateNameException(other.name);
          }
        }
        final id = entry.id == null
            ? const Value<int>.absent()
            : Value(entry.id!);
        switch (kind) {
          case ListKind.category:
            await _db
                .into(_db.categories)
                .insertOnConflictUpdate(
                  CategoriesCompanion.insert(
                    id: id,
                    name: name,
                    color: entry.color!,
                    icon: entry.icon!,
                    inSubscriptions: Value(entry.inSubscriptions),
                    inExpenses: Value(entry.inExpenses),
                    inBudget: Value(entry.inBudget),
                    archived: Value(entry.archived),
                  ),
                );
          case ListKind.flair:
            await _db
                .into(_db.flairs)
                .insertOnConflictUpdate(
                  FlairsCompanion.insert(
                    id: id,
                    name: name,
                    color: entry.color!,
                    archived: Value(entry.archived),
                  ),
                );
          case ListKind.paymentMethod:
            await _db
                .into(_db.paymentMethods)
                .insertOnConflictUpdate(
                  PaymentMethodsCompanion.insert(
                    id: id,
                    name: name,
                    archived: Value(entry.archived),
                  ),
                );
        }
      });

  Future<void> setArchived(ListKind kind, int id, bool archived) =>
      switch (kind) {
        ListKind.category =>
          (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
            CategoriesCompanion(archived: Value(archived)),
          ),
        ListKind.flair =>
          (_db.update(_db.flairs)..where((t) => t.id.equals(id))).write(
            FlairsCompanion(archived: Value(archived)),
          ),
        ListKind.paymentMethod =>
          (_db.update(_db.paymentMethods)..where((t) => t.id.equals(id))).write(
            PaymentMethodsCompanion(archived: Value(archived)),
          ),
      };

  /// Deletes an entry. Subscriptions that used a category or payment method
  /// move to [moveTo], or to none. A flair just comes off them.
  Future<void> delete(ListKind kind, int id, {int? moveTo}) =>
      _db.transaction(() async {
        switch (kind) {
          case ListKind.category:
            await (_db.update(_db.subscriptions)
                  ..where((s) => s.categoryId.equals(id)))
                .write(SubscriptionsCompanion(categoryId: Value(moveTo)));
            await (_db.delete(
              _db.categories,
            )..where((t) => t.id.equals(id))).go();
          case ListKind.flair:
            await (_db.delete(_db.flairs)..where((t) => t.id.equals(id))).go();
          case ListKind.paymentMethod:
            await (_db.update(_db.subscriptions)
                  ..where((s) => s.paymentMethodId.equals(id)))
                .write(SubscriptionsCompanion(paymentMethodId: Value(moveTo)));
            await (_db.delete(
              _db.paymentMethods,
            )..where((t) => t.id.equals(id))).go();
        }
      });
}
