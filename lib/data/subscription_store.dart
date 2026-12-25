import 'package:drift/drift.dart';

import '../core/day.dart';
import '../features/subscriptions/billing_cycle.dart';
import '../features/subscriptions/renewal.dart';
import 'database.dart';

/// What the add and edit form fills in.
class SubscriptionDraft {
  const SubscriptionDraft({
    required this.name,
    required this.cycle,
    required this.nextDate,
    this.isTrial = false,
    this.autoRenew = true,
    this.price,
    this.currency = 'INR',
    this.rate,
    this.categoryId,
    this.paymentMethodId,
    this.notes = '',
    this.flairIds = const {},
    this.reminderDays = const {},
  });

  final String name;
  final BillingCycle cycle;
  final Day nextDate;
  final bool isTrial;
  final bool autoRenew;
  final int? price;
  final String currency;
  final double? rate;
  final int? categoryId;
  final int? paymentMethodId;
  final String notes;
  final Set<int> flairIds;
  final Set<int> reminderDays;
}

/// Everything that changes a subscription. Each action is saved completely or
/// not at all.
class SubscriptionStore {
  SubscriptionStore(this._db);

  final AppDatabase _db;

  Future<int> add(SubscriptionDraft draft, {required Day today}) =>
      _db.transaction(() async {
        final schedule = Schedule(
          status: _liveStatus(draft),
          autoRenew: draft.autoRenew,
          nextDate: draft.nextDate,
          cycle: draft.cycle,
          billingDay: draft.nextDate.day,
        ).withoutPastDates(today);
        final id = await _db
            .into(_db.subscriptions)
            .insert(_fields(draft, schedule));
        await _saveLinks(id, draft);
        await _recordPrice(id, draft, from: today);
        return id;
      });

  Future<void> edit(int id, SubscriptionDraft draft, {required Day today}) =>
      _db.transaction(() async {
        final old = await _get(id);
        final dateChanged = draft.nextDate != old.nextDate;
        final schedule = Schedule(
          status: old.status.isLive ? _liveStatus(draft) : old.status,
          autoRenew: draft.autoRenew,
          nextDate: draft.nextDate,
          cycle: draft.cycle,
          // A plan billed on the 31st shows 28 February as its next date.
          // Keep the 31st unless the date itself was edited.
          billingDay: dateChanged ? draft.nextDate.day : old.billingDay,
          resumeDate: old.resumeDate,
        ).withoutPastDates(today);
        await _update(id, _fields(draft, schedule));
        await _saveLinks(id, draft);
        if (draft.price != old.price || draft.currency != old.currency) {
          await _recordPrice(id, draft, from: schedule.nextDate);
        }
      });

  /// Logs renewals and changes statuses for every date that has passed.
  Future<void> catchUp(Day today) => _db.transaction(() async {
    for (final item in await _db.select(_db.subscriptions).get()) {
      final schedule = item.schedule;
      final result = schedule.catchUp(today);
      if (!identical(result.schedule, schedule)) await _apply(item, result);
    }
  });

  /// The answer to "Did you renew?" was yes, for the renewal on [due].
  ///
  /// Does nothing if that one is already settled, so tapping twice cannot log
  /// two payments.
  Future<void> confirmRenewal(int id, {required Day due}) =>
      _db.transaction(() async {
        final item = await _get(id);
        if (item.nextDate != due) return;
        await _apply(item, item.schedule.renew());
      });

  /// The answer to "Did you renew?" was no.
  Future<void> declineRenewal(int id) => _update(
    id,
    const SubscriptionsCompanion(status: Value(SubscriptionStatus.expired)),
  );

  Future<void> skipRenewal(int id) => _db.transaction(() async {
    final item = await _get(id);
    await _apply(item, Renewal(item.schedule.skip()));
  });

  Future<void> pause(int id, {Day? resumeOn}) => _update(
    id,
    SubscriptionsCompanion(
      status: const Value(SubscriptionStatus.paused),
      resumeDate: Value(resumeOn),
    ),
  );

  Future<void> resume(int id, {required Day today}) =>
      _db.transaction(() async {
        final item = await _get(id);
        await _apply(item, Renewal(item.schedule.resume(today)));
      });

  Future<void> cancel(int id) => _update(
    id,
    const SubscriptionsCompanion(
      status: Value(SubscriptionStatus.cancelled),
      resumeDate: Value(null),
    ),
  );

  /// Removes the subscription and its payments for good.
  Future<void> delete(int id) =>
      (_db.delete(_db.subscriptions)..where((s) => s.id.equals(id))).go();

  Future<void> correctPayment(
    int paymentId, {
    required Day date,
    required int? amount,
  }) => (_db.update(_db.payments)..where((p) => p.id.equals(paymentId))).write(
    PaymentsCompanion(date: Value(date), amount: Value(amount)),
  );

  Future<void> removePayment(int paymentId) =>
      (_db.delete(_db.payments)..where((p) => p.id.equals(paymentId))).go();

  /// Switches the default currency and re-bases every stored rate on it.
  ///
  /// [rate] is how much of [currency] one unit of the old default buys.
  Future<void> changeDefaultCurrency(String currency, {required double rate}) =>
      _db.transaction(() async {
        final settings = await _db.select(_db.settings).getSingle();
        final old = settings.defaultCurrency;
        if (currency == old) return;

        Value<double?> rebased(String itemCurrency, double? itemRate) {
          if (itemCurrency == currency) return const Value(null);
          if (itemCurrency == old) return Value(rate);
          return Value(itemRate == null ? null : itemRate * rate);
        }

        for (final item in await _db.select(_db.subscriptions).get()) {
          await _update(
            item.id,
            SubscriptionsCompanion(rate: rebased(item.currency, item.rate)),
          );
        }
        for (final payment in await _db.select(_db.payments).get()) {
          await (_db.update(
            _db.payments,
          )..where((p) => p.id.equals(payment.id))).write(
            PaymentsCompanion(rate: rebased(payment.currency, payment.rate)),
          );
        }
        await _db
            .update(_db.settings)
            .write(SettingsCompanion(defaultCurrency: Value(currency)));
      });

  SubscriptionStatus _liveStatus(SubscriptionDraft draft) =>
      draft.isTrial ? SubscriptionStatus.trial : SubscriptionStatus.active;

  Future<Subscription> _get(int id) => (_db.select(
    _db.subscriptions,
  )..where((s) => s.id.equals(id))).getSingle();

  Future<void> _update(int id, SubscriptionsCompanion changes) => (_db.update(
    _db.subscriptions,
  )..where((s) => s.id.equals(id))).write(changes);

  Future<void> _apply(Subscription item, Renewal renewal) async {
    final schedule = renewal.schedule;
    await _update(
      item.id,
      SubscriptionsCompanion(
        status: Value(schedule.status),
        nextDate: Value(schedule.nextDate),
        resumeDate: Value(schedule.resumeDate),
      ),
    );
    for (final date in renewal.paidOn) {
      await _db
          .into(_db.payments)
          .insert(
            PaymentsCompanion.insert(
              subscriptionId: item.id,
              date: date,
              amount: Value(item.price),
              currency: item.currency,
              rate: Value(item.rate),
            ),
          );
    }
  }

  SubscriptionsCompanion _fields(SubscriptionDraft draft, Schedule schedule) =>
      SubscriptionsCompanion.insert(
        name: draft.name.trim(),
        status: schedule.status,
        cycleUnit: draft.cycle.unit,
        cycleCount: draft.cycle.count,
        nextDate: schedule.nextDate,
        billingDay: schedule.billingDay,
        resumeDate: Value(schedule.resumeDate),
        autoRenew: draft.autoRenew,
        price: Value(draft.price),
        currency: draft.currency,
        rate: Value(draft.rate),
        categoryId: Value(draft.categoryId),
        paymentMethodId: Value(draft.paymentMethodId),
        notes: Value(draft.notes),
      );

  Future<void> _saveLinks(int id, SubscriptionDraft draft) async {
    await (_db.delete(
      _db.subscriptionFlairs,
    )..where((l) => l.subscriptionId.equals(id))).go();
    await (_db.delete(
      _db.subscriptionReminders,
    )..where((r) => r.subscriptionId.equals(id))).go();
    await _db.batch((b) {
      b.insertAll(_db.subscriptionFlairs, [
        for (final flairId in draft.flairIds)
          SubscriptionFlairsCompanion.insert(
            subscriptionId: id,
            flairId: flairId,
          ),
      ]);
      b.insertAll(_db.subscriptionReminders, [
        for (final days in draft.reminderDays)
          SubscriptionRemindersCompanion.insert(
            subscriptionId: id,
            daysBefore: days,
          ),
      ]);
    });
  }

  Future<void> _recordPrice(
    int id,
    SubscriptionDraft draft, {
    required Day from,
  }) async {
    final price = draft.price;
    if (price == null) return;
    await _db
        .into(_db.priceChanges)
        .insertOnConflictUpdate(
          PriceChangesCompanion.insert(
            subscriptionId: id,
            startDate: from,
            price: price,
            currency: draft.currency,
          ),
        );
  }
}
