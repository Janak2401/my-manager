import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/lists_store.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';

import '../test_app.dart';

void main() {
  late AppDatabase db;
  late ListsStore lists;

  setUp(() {
    db = memoryDatabase();
    lists = ListsStore(db);
  });
  tearDown(() => db.close());

  Future<ListEntry> entry(ListKind kind, String name) async =>
      (await lists.watch(kind).first).singleWhere((e) => e.name == name);
  Future<List<String>> names(ListKind kind) async => [
    for (final e in await lists.watch(kind).first) e.name,
  ];
  Future<void> addSubscription({
    int? category,
    int? method,
    Set<int> flairs = const {},
  }) => SubscriptionStore(db).add(
    SubscriptionDraft(
      name: 'Netflix',
      cycle: BillingCycle.monthly,
      nextDate: Day(2027, 1, 20),
      categoryId: category,
      paymentMethodId: method,
      flairIds: flairs,
    ),
    today: Day(2026, 12, 25),
  );

  ListEntry sample(String name) =>
      ListEntry(name: name, color: 0xFF2F5BD0, icon: 'music');

  for (final kind in ListKind.values) {
    test('${kind.name}: add, rename, archive, restore, delete', () async {
      await lists.save(kind, sample('  Music '));
      final added = await entry(kind, 'Music');
      expect(added.usedBy, 0);

      await lists.save(
        kind,
        ListEntry(id: added.id, name: 'Songs', color: 0xFFB3261E, icon: 'play'),
      );
      expect((await entry(kind, 'Songs')).id, added.id);

      await lists.setArchived(kind, added.id!, true);
      expect((await names(kind)).last, 'Songs');
      expect((await entry(kind, 'Songs')).archived, isTrue);
      await lists.setArchived(kind, added.id!, false);
      expect((await entry(kind, 'Songs')).archived, isFalse);

      await lists.delete(kind, added.id!);
      expect(await names(kind), isNot(contains('Songs')));
    });

    test('${kind.name}: refuses a name that is already there', () async {
      await lists.save(kind, sample('Music'));
      final music = await entry(kind, 'Music');
      await expectLater(
        lists.save(kind, sample('music')),
        throwsA(isA<DuplicateNameException>()),
      );
      // Changing only the capitals of the same entry is fine.
      await lists.save(
        kind,
        ListEntry(id: music.id, name: 'MUSIC', color: 1, icon: 'music'),
      );
      expect(await names(kind), contains('MUSIC'));
    });
  }

  test('editing or archiving never detaches subscriptions', () async {
    await addSubscription(category: 1, method: 1, flairs: {1});
    for (final kind in ListKind.values) {
      final used = (await lists.watch(kind).first).singleWhere(
        (e) => e.id == 1,
      );
      expect(used.usedBy, 1);
      await lists.save(
        kind,
        ListEntry(id: 1, name: 'Renamed', color: 1, icon: 'tag'),
      );
      await lists.setArchived(kind, 1, true);
      expect((await entry(kind, 'Renamed')).usedBy, 1);
    }
  });

  test('deleting moves subscriptions to the chosen entry', () async {
    await addSubscription(category: 1, method: 1);
    await lists.delete(ListKind.category, 1, moveTo: 2);
    await lists.delete(ListKind.paymentMethod, 1);
    final item = await db.select(db.subscriptions).getSingle();
    expect(item.categoryId, 2);
    expect(item.paymentMethodId, isNull);
  });

  test('deleting a flair takes it off subscriptions', () async {
    await addSubscription(flairs: {1, 2});
    await lists.delete(ListKind.flair, 1);
    final links = await db.select(db.subscriptionFlairs).get();
    expect([for (final link in links) link.flairId], [2]);
  });
}
