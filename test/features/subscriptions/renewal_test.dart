import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';
import 'package:manager/features/subscriptions/renewal.dart';

Schedule schedule(
  Day nextDate, {
  SubscriptionStatus status = SubscriptionStatus.active,
  bool autoRenew = true,
  BillingCycle cycle = BillingCycle.monthly,
  int? billingDay,
  Day? resumeDate,
}) => Schedule(
  status: status,
  autoRenew: autoRenew,
  nextDate: nextDate,
  cycle: cycle,
  billingDay: billingDay ?? nextDate.day,
  resumeDate: resumeDate,
);

/// The next [count] renewals after [start].
List<String> dates(BillingCycle cycle, Day start, int count) {
  final result = <String>[];
  var date = start;
  for (var i = 0; i < count; i++) {
    date = cycle.next(date, billingDay: start.day);
    result.add('$date');
  }
  return result;
}

void main() {
  final today = Day(2026, 12, 25);

  group('renewal dates', () {
    test('every preset cycle', () {
      final start = Day(2026, 11, 15);
      expect(dates(BillingCycle.weekly, start, 1), ['2026-11-22']);
      expect(dates(BillingCycle.monthly, start, 2), [
        '2026-12-15',
        '2027-01-15',
      ]);
      expect(dates(BillingCycle.quarterly, start, 1), ['2027-02-15']);
      expect(dates(BillingCycle.semiAnnual, start, 1), ['2027-05-15']);
      expect(dates(BillingCycle.annual, start, 1), ['2027-11-15']);
    });

    test('every 28 days', () {
      expect(dates(const BillingCycle(CycleUnit.day, 28), Day(2027, 1, 5), 2), [
        '2027-02-02',
        '2027-03-02',
      ]);
    });

    test('the 31st uses the last day of short months, then returns', () {
      expect(dates(BillingCycle.monthly, Day(2027, 1, 31), 4), [
        '2027-02-28',
        '2027-03-31',
        '2027-04-30',
        '2027-05-31',
      ]);
    });

    test('29 February returns in the next leap year', () {
      expect(dates(BillingCycle.annual, Day(2028, 2, 29), 4), [
        '2029-02-28',
        '2030-02-28',
        '2031-02-28',
        '2032-02-29',
      ]);
    });
  });

  group('autopay', () {
    test('is still due on the day itself', () {
      final result = schedule(today).catchUp(today);
      expect(result.schedule.nextDate, today);
      expect(result.paidOn, isEmpty);
    });

    test('is paid and moved on the day after', () {
      final result = schedule(today).catchUp(today.addDays(1));
      expect(result.schedule.nextDate, Day(2027, 1, 25));
      expect(result.paidOn, [today]);
    });

    test('logs every renewal missed while the app was closed', () {
      final result = schedule(Day(2026, 8, 31)).catchUp(today);
      expect(result.paidOn.map((d) => '$d'), [
        '2026-08-31',
        '2026-09-30',
        '2026-10-31',
        '2026-11-30',
      ]);
      expect(result.schedule.nextDate, Day(2026, 12, 31));
    });

    test('catching up twice changes nothing more', () {
      final once = schedule(Day(2026, 10, 1)).catchUp(today);
      final twice = once.schedule.catchUp(today);
      expect(twice.paidOn, isEmpty);
      expect(twice.schedule.nextDate, once.schedule.nextDate);
    });
  });

  group('manual', () {
    final gym = schedule(Day(2026, 12, 24), autoRenew: false);

    test('waits for an answer instead of moving', () {
      final result = gym.catchUp(today);
      expect(result.schedule.nextDate, Day(2026, 12, 24));
      expect(result.paidOn, isEmpty);
      expect(gym.needsConfirmation(today), isTrue);
      expect(gym.needsConfirmation(Day(2026, 12, 23)), isFalse);
    });

    test('yes logs one payment and moves the date', () {
      final result = gym.renew();
      expect(result.paidOn, [Day(2026, 12, 24)]);
      expect(result.schedule.nextDate, Day(2027, 1, 24));
    });

    test('skip moves the date without a payment', () {
      expect(gym.skip().nextDate, Day(2027, 1, 24));
    });
  });

  group('trial', () {
    test('becomes active and logs the first payment', () {
      final result = schedule(
        Day(2026, 12, 20),
        status: SubscriptionStatus.trial,
      ).catchUp(today);
      expect(result.schedule.status, SubscriptionStatus.active);
      expect(result.paidOn, [Day(2026, 12, 20)]);
      expect(result.schedule.nextDate, Day(2027, 1, 20));
    });

    test('a manual trial asks first', () {
      final trial = schedule(
        Day(2026, 12, 20),
        status: SubscriptionStatus.trial,
        autoRenew: false,
      );
      expect(trial.catchUp(today).schedule.status, SubscriptionStatus.trial);
      expect(trial.needsConfirmation(today), isTrue);
      expect(trial.renew().schedule.status, SubscriptionStatus.active);
    });
  });

  group('paused', () {
    test('stays put without a resume date', () {
      final result = schedule(
        Day(2026, 12, 20),
        status: SubscriptionStatus.paused,
      ).catchUp(Day(2027, 12, 1));
      expect(result.schedule.status, SubscriptionStatus.paused);
      expect(result.schedule.nextDate, Day(2026, 12, 20));
      expect(result.paidOn, isEmpty);
    });

    test('resumes on its date, then logs only what came after', () {
      final paused = schedule(
        Day(2026, 9, 20),
        status: SubscriptionStatus.paused,
        resumeDate: Day(2026, 11, 1),
      );
      expect(
        paused.catchUp(Day(2026, 10, 31)).schedule.status,
        SubscriptionStatus.paused,
      );
      final result = paused.catchUp(today);
      expect(result.schedule.status, SubscriptionStatus.active);
      expect(result.paidOn.map((d) => '$d'), ['2026-11-20', '2026-12-20']);
      expect(result.schedule.nextDate, Day(2027, 1, 20));
      expect(result.schedule.resumeDate, isNull);
    });
  });

  test('cancelled works through its last day, then expires', () {
    final item = schedule(today, status: SubscriptionStatus.cancelled);
    expect(item.catchUp(today).schedule.status, SubscriptionStatus.cancelled);
    final after = item.catchUp(today.addDays(1));
    expect(after.schedule.status, SubscriptionStatus.expired);
    expect(after.paidOn, isEmpty);
  });
}
