import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';
import 'package:manager/features/subscriptions/renewal.dart';
import 'package:manager/features/subscriptions/totals.dart';

void main() {
  final today = Day(2026, 12, 25);
  late AppDatabase db;
  late SubscriptionStore store;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    store = SubscriptionStore(db);
  });
  tearDown(() => db.close());

  Future<Subscription> get(int id) =>
      (db.select(db.subscriptions)..where((s) => s.id.equals(id))).getSingle();
  Future<List<Payment>> payments() => db.select(db.payments).get();
  Future<List<String>> prices() async => [
    for (final p in await db.select(db.priceChanges).get())
      '${p.startDate} ${p.price}',
  ];

  SubscriptionDraft draft({
    String name = 'YouTube',
    BillingCycle cycle = BillingCycle.monthly,
    Day? nextDate,
    int? price = 15000,
    bool autoRenew = true,
    bool isTrial = false,
    String currency = 'INR',
    double? rate,
    int? categoryId,
    Set<int> flairIds = const {},
    Set<int> reminderDays = const {},
  }) => SubscriptionDraft(
    name: name,
    cycle: cycle,
    nextDate: nextDate ?? Day(2027, 1, 16),
    price: price,
    autoRenew: autoRenew,
    isTrial: isTrial,
    currency: currency,
    rate: rate,
    categoryId: categoryId,
    flairIds: flairIds,
    reminderDays: reminderDays,
  );

  test('starts with settings and a few lists', () async {
    final settings = await db.select(db.settings).getSingle();
    expect(settings.defaultCurrency, 'INR');
    expect(settings.reminderMinute, 9 * 60);
    expect(await db.select(db.categories).get(), hasLength(3));
    expect(await db.select(db.flairs).get(), hasLength(3));
    expect(await db.select(db.paymentMethods).get(), hasLength(4));
  });

  test('adding with a past date moves it on without payments', () async {
    final id = await store.add(
      draft(nextDate: Day(2026, 10, 16)),
      today: today,
    );
    expect((await get(id)).nextDate, Day(2027, 1, 16));
    expect(await payments(), isEmpty);
  });

  test('adding a manual one with a past date keeps it, to ask', () async {
    final id = await store.add(
      draft(nextDate: Day(2026, 12, 24), autoRenew: false),
      today: today,
    );
    expect((await get(id)).schedule.needsConfirmation(today), isTrue);
  });

  test('catching up logs payments once, at the price of the time', () async {
    final id = await store.add(draft(), today: today);
    await store.catchUp(Day(2027, 2, 20));
    await store.catchUp(Day(2027, 2, 20));
    await store.edit(
      id,
      draft(nextDate: Day(2027, 3, 16), price: 20000),
      today: Day(2027, 2, 20),
    );
    await store.catchUp(Day(2027, 3, 17));

    expect(
      [for (final p in await payments()) '${p.date} ${p.amount}'],
      ['2027-01-16 15000', '2027-02-16 15000', '2027-03-16 20000'],
    );
    expect(await prices(), ['2026-12-25 15000', '2027-03-16 20000']);
  });

  test('editing the name keeps a plan billed on the 31st', () async {
    final id = await store.add(draft(nextDate: Day(2027, 1, 31)), today: today);
    await store.catchUp(Day(2027, 2, 1));
    expect((await get(id)).nextDate, Day(2027, 2, 28));

    await store.edit(
      id,
      draft(name: 'New name', nextDate: Day(2027, 2, 28)),
      today: Day(2027, 2, 1),
    );
    await store.catchUp(Day(2027, 3, 1));
    expect((await get(id)).nextDate, Day(2027, 3, 31));
  });

  test('confirm, skip and decline a manual renewal', () async {
    final id = await store.add(
      draft(nextDate: Day(2026, 12, 24), autoRenew: false),
      today: today,
    );
    final due = (await get(id)).nextDate;
    await store.confirmRenewal(id, due: due);
    // A second tap on the same question changes nothing.
    await store.confirmRenewal(id, due: due);
    expect((await get(id)).nextDate, Day(2027, 1, 24));
    expect(await payments(), hasLength(1));

    await store.skipRenewal(id);
    expect((await get(id)).nextDate, Day(2027, 2, 24));
    expect(await payments(), hasLength(1));

    await store.declineRenewal(id);
    expect((await get(id)).status, SubscriptionStatus.expired);
  });

  test('pause with a resume date, then resume by itself', () async {
    final id = await store.add(draft(), today: today);
    await store.pause(id, resumeOn: Day(2027, 3, 1));
    await store.catchUp(Day(2027, 2, 28));
    expect((await get(id)).status, SubscriptionStatus.paused);
    await store.catchUp(Day(2027, 3, 1));
    final item = await get(id);
    expect(item.status, SubscriptionStatus.active);
    expect(item.nextDate, Day(2027, 3, 16));
    expect(item.resumeDate, isNull);
    expect(await payments(), isEmpty);
  });

  test('editing a paused subscription leaves it paused', () async {
    final id = await store.add(draft(), today: today);
    await store.pause(id, resumeOn: Day(2027, 3, 1));
    await store.edit(id, draft(name: 'Renamed'), today: today);
    final item = await get(id);
    expect(item.status, SubscriptionStatus.paused);
    expect(item.resumeDate, Day(2027, 3, 1));
  });

  test('cancel, expire, then resume later', () async {
    final id = await store.add(draft(), today: today);
    await store.cancel(id);
    await store.catchUp(Day(2027, 1, 17));
    expect((await get(id)).status, SubscriptionStatus.expired);
    await store.resume(id, today: Day(2027, 6, 1));
    final item = await get(id);
    expect(item.status, SubscriptionStatus.active);
    expect(item.nextDate, Day(2027, 6, 16));
    expect(await payments(), isEmpty);
  });

  test('payments can be corrected and removed', () async {
    await store.add(draft(price: null), today: today);
    await store.catchUp(Day(2027, 1, 17));
    final logged = (await payments()).single;
    expect(logged.amount, isNull);

    await store.correctPayment(
      logged.id,
      date: Day(2027, 1, 18),
      amount: 14900,
    );
    final corrected = (await payments()).single;
    expect(corrected.date, Day(2027, 1, 18));
    expect(corrected.amount, 14900);
    await store.removePayment(logged.id);
    expect(await payments(), isEmpty);
  });

  test('deleting removes everything that belonged to it', () async {
    final id = await store.add(
      draft(flairIds: {1, 2}, reminderDays: {0, 3}),
      today: today,
    );
    await store.catchUp(Day(2027, 1, 17));
    await store.delete(id);
    expect(await payments(), isEmpty);
    expect(await prices(), isEmpty);
    expect(await db.select(db.subscriptionFlairs).get(), isEmpty);
    expect(await db.select(db.subscriptionReminders).get(), isEmpty);
    expect(await db.select(db.flairs).get(), hasLength(3));
  });

  test('a list entry can go without losing the subscription', () async {
    final id = await store.add(
      draft(categoryId: 1, flairIds: {1}),
      today: today,
    );
    await (db.delete(db.categories)..where((c) => c.id.equals(1))).go();
    await (db.delete(db.flairs)..where((f) => f.id.equals(1))).go();
    expect((await get(id)).categoryId, isNull);
    expect(await db.select(db.subscriptionFlairs).get(), isEmpty);
  });

  test('a failed save changes nothing', () async {
    await expectLater(
      store.add(draft(flairIds: {999}), today: today),
      throwsA(anything),
    );
    expect(await db.select(db.subscriptions).get(), isEmpty);
  });

  test('changing the default currency keeps the real totals', () async {
    final rupees = await store.add(draft(price: 84000), today: today);
    final dollars = await store.add(
      draft(price: 1000, currency: 'USD', rate: 84),
      today: today,
    );
    final euros = await store.add(
      draft(price: 1000, currency: 'EUR', rate: 92.4),
      today: today,
    );
    await store.catchUp(Day(2027, 1, 17));
    await store.changeDefaultCurrency('USD', rate: 1 / 84);

    expect((await get(rupees)).rate, closeTo(1 / 84, 1e-9));
    expect((await get(dollars)).rate, isNull);
    expect((await get(euros)).rate, closeTo(1.1, 1e-9));
    final result = monthTotal(
      subscriptions: await db.select(db.subscriptions).get(),
      payments: await payments(),
      month: Day(2027, 1, 1),
      currency: 'USD',
    );
    expect(result.alreadyPaid, 1000 + 1000 + 1100);
  });

  test('the six subscriptions from the phone note', () async {
    // Prices are not in the note. Netflix's cycle is assumed to be monthly.
    final note = {
      'Netflix': (BillingCycle.monthly, Day(2026, 12, 20)),
      'Google AI Pro': (BillingCycle.quarterly, Day(2027, 1, 21)),
      'Crunchyroll': (BillingCycle.annual, Day(2027, 7, 15)),
      'Prime': (BillingCycle.annual, Day(2027, 7, 23)),
      'Hotstar': (BillingCycle.annual, Day(2027, 8, 15)),
      // The note only says "16th"; this month's has already passed.
      'YouTube': (BillingCycle.monthly, Day(2026, 12, 16)),
    };
    for (final MapEntry(key: name, value: (cycle, date)) in note.entries) {
      final id = await store.add(
        draft(name: name, cycle: cycle, nextDate: date, price: null),
        today: today,
      );
      if (name == 'Netflix') await store.pause(id);
    }

    Future<Map<String, String>> state() async => {
      for (final s in await db.select(db.subscriptions).get())
        s.name: '${s.status.name} ${s.nextDate}',
    };

    await store.catchUp(today);
    expect(await state(), {
      'Netflix': 'paused 2027-01-20',
      'Google AI Pro': 'active 2027-01-21',
      'Crunchyroll': 'active 2027-07-15',
      'Prime': 'active 2027-07-23',
      'Hotstar': 'active 2027-08-15',
      'YouTube': 'active 2027-01-16',
    });
    expect(await payments(), isEmpty);

    await store.catchUp(Day(2027, 8, 31));
    expect(await state(), {
      'Netflix': 'paused 2027-01-20',
      'Google AI Pro': 'active 2027-10-21',
      'Crunchyroll': 'active 2028-07-15',
      'Prime': 'active 2028-07-23',
      'Hotstar': 'active 2028-08-15',
      'YouTube': 'active 2027-09-16',
    });
  });
}
