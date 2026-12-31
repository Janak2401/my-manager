import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/day_format.dart';
import 'package:manager/data/database.dart';
import 'package:manager/features/reminders/reminder_plan.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';
import 'package:manager/features/subscriptions/renewal.dart';
import 'package:manager/features/subscriptions/subscription_item.dart';

SubscriptionItem item(
  Day nextDate, {
  int id = 1,
  List<int> days = const [3, 0],
  BillingCycle cycle = BillingCycle.monthly,
  SubscriptionStatus status = SubscriptionStatus.active,
  bool autoRenew = true,
  Day? resumeDate,
  int? price = 19900,
}) => SubscriptionItem(
  Subscription(
    id: id,
    name: 'Netflix',
    status: status,
    cycleUnit: cycle.unit,
    cycleCount: cycle.count,
    nextDate: nextDate,
    billingDay: nextDate.day,
    resumeDate: resumeDate,
    autoRenew: autoRenew,
    price: price,
    currency: 'INR',
    notes: '',
  ),
  reminderDays: days,
);

void main() {
  final now = DateTime(2026, 12, 25, 14);

  List<Reminder> plan(List<SubscriptionItem> items, {DateTime? at}) =>
      planReminders(
        items,
        minuteOfDay: 540,
        dates: DayFormat.dayFirst,
        now: at ?? now,
      );
  List<String> dates(List<Reminder> reminders) => [
    for (final r in reminders) '${Day.of(r.at)}',
  ];

  test('plans about three months ahead, at the chosen time', () {
    final result = plan([item(Day(2027, 1, 10))]);
    expect(dates(result), [
      '2027-01-07',
      '2027-01-10',
      '2027-02-07',
      '2027-02-10',
      '2027-03-07',
      '2027-03-10',
    ]);
    expect(result.first.at, DateTime(2027, 1, 7, 9));
    expect(result.first.title, 'Netflix renews in 3 days');
    expect(result.first.body, '₹199 will be charged on 10/01/2027.');
    expect(result[1].title, 'Netflix renews today');
  });

  test('a yearly plan far away still gets its next reminders', () {
    final annual = item(
      Day(2027, 11, 20),
      cycle: BillingCycle.annual,
      days: [7, 3, 0],
    );
    expect(dates(plan([annual])), ['2027-11-13', '2027-11-17', '2027-11-20']);
  });

  test('moves to the next year once this one has no reminders left', () {
    final annual = item(Day(2026, 12, 25), cycle: BillingCycle.annual);
    expect(dates(plan([annual])), ['2027-12-22', '2027-12-25']);
  });

  test('a time already gone today is left out', () {
    final due = item(Day(2026, 12, 25), days: [0]);
    expect(dates(plan([due])).first, '2027-01-25');
    expect(
      dates(plan([due], at: DateTime(2026, 12, 25, 8))).first,
      '2026-12-25',
    );
  });

  test('a manual plan is only reminded about its own date', () {
    final result = plan([item(Day(2027, 1, 1), autoRenew: false)]);
    expect(dates(result), ['2026-12-29', '2027-01-01']);
    expect(result.first.title, 'Netflix expires in 3 days');
    expect(result.first.body, 'Renew it by 01/01/2027 to keep it (₹199).');
    expect(plan([item(Day(2026, 12, 20), autoRenew: false)]), isEmpty);
  });

  test('a trial says so, but only until it becomes a subscription', () {
    final result = plan([
      item(Day(2027, 1, 1), status: SubscriptionStatus.trial, days: [1]),
    ]);
    expect(result.first.title, 'Netflix trial ends tomorrow');
    expect(result[1].title, 'Netflix renews tomorrow');
  });

  test('cancelled gets one, the day before it ends', () {
    final result = plan([
      item(Day(2027, 1, 1), status: SubscriptionStatus.cancelled),
    ]);
    expect(dates(result), ['2026-12-31']);
    expect(result.single.title, 'Netflix ends tomorrow');
  });

  test('paused, expired and switched off stay quiet', () {
    final date = Day(2027, 1, 1);
    expect(
      plan([
        item(date, status: SubscriptionStatus.paused),
        item(date, status: SubscriptionStatus.expired),
        item(date, days: []),
      ]),
      isEmpty,
    );
  });

  test('paused with a resume date is reminded from then on', () {
    final result = plan([
      item(
        Day(2027, 1, 1),
        status: SubscriptionStatus.paused,
        resumeDate: Day(2027, 1, 15),
        days: [0],
      ),
    ]);
    expect(dates(result).first, '2027-02-01');
  });

  test('never two on one day for the same plan, and ids never clash', () {
    final weekly = [
      for (final id in [1, 2])
        item(Day(2027, 1, 1), id: id, cycle: BillingCycle.weekly, days: [7, 0]),
    ];
    final result = plan(weekly);
    expect(result.map((r) => r.id).toSet(), hasLength(result.length));
    final first = plan([weekly.first]);
    expect(dates(first).toSet(), hasLength(first.length));
    expect(first[1].title, 'Netflix renews today');
  });

  test('opening the app just after the time keeps a late reminder', () {
    final due = item(Day(2026, 12, 25), days: [0]);
    final before = plan([due], at: DateTime(2026, 12, 25, 8));
    final waiting = {for (final r in before) r.id};
    final now = DateTime(2026, 12, 25, 9, 1);
    final after = plan([due], at: now);
    final changes = reminderChanges(after, waiting: waiting, now: now);
    expect(changes.cancel, isEmpty);
    expect(dates(changes.schedule).first, '2027-01-25');

    // Deleting the subscription still removes it.
    expect(
      reminderChanges([], waiting: waiting, now: now).cancel,
      unorderedEquals(waiting),
    );
  });

  test('stays under the phone limit, keeping the soonest', () {
    final many = [
      for (var id = 1; id <= 60; id++)
        item(Day(2027, 1, 1), id: id, cycle: BillingCycle.weekly, days: [0]),
    ];
    final result = plan(many);
    expect(result, hasLength(400));
    expect(dates(result).first, '2027-01-01');
  });
}
