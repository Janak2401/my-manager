import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/money.dart';
import 'package:manager/data/database.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';
import 'package:manager/features/subscriptions/renewal.dart';
import 'package:manager/features/subscriptions/totals.dart';

Subscription item(
  Day nextDate,
  int? price, {
  BillingCycle cycle = BillingCycle.monthly,
  SubscriptionStatus status = SubscriptionStatus.active,
  String currency = 'INR',
  double? rate,
}) => Subscription(
  id: 1,
  name: 'Test',
  status: status,
  cycleUnit: cycle.unit,
  cycleCount: cycle.count,
  nextDate: nextDate,
  billingDay: nextDate.day,
  autoRenew: true,
  price: price,
  currency: currency,
  rate: rate,
  notes: '',
);

Payment payment(
  Day date,
  int? amount, {
  String currency = 'INR',
  double? rate,
}) => Payment(
  id: 1,
  subscriptionId: 1,
  date: date,
  amount: amount,
  currency: currency,
  rate: rate,
);

MonthTotal total(
  List<Subscription> items,
  Day month, [
  List<Payment> payments = const [],
]) => monthTotal(
  subscriptions: items,
  payments: payments,
  month: month,
  currency: 'INR',
);

void main() {
  final december = Day(2026, 12, 25);

  test('separates what is paid from what is left', () {
    final result = total(
      [item(Day(2026, 12, 28), 90000), item(Day(2027, 1, 16), 15000)],
      december,
      [payment(Day(2026, 12, 16), 15000), payment(Day(2026, 11, 16), 15000)],
    );
    expect(result.leftToPay, 90000);
    expect(result.alreadyPaid, 15000);
  });

  test('looks ahead to later months', () {
    final items = [
      item(Day(2027, 1, 16), 15000),
      item(Day(2027, 7, 15), 100000, cycle: BillingCycle.annual),
    ];
    expect(total(items, Day(2027, 6, 1)).leftToPay, 15000);
    expect(total(items, Day(2027, 7, 1)).leftToPay, 115000);
  });

  test('counts every weekly charge in a month', () {
    final weekly = item(Day(2027, 1, 1), 1000, cycle: BillingCycle.weekly);
    expect(total([weekly], Day(2027, 1, 1)).leftToPay, 5000);
  });

  test('ignores paused, cancelled and expired', () {
    final items = [
      for (final status in SubscriptionStatus.values)
        item(Day(2026, 12, 28), 100, status: status),
    ];
    expect(total(items, december).leftToPay, 200);
    expect(averagePerMonth(items, currency: 'INR'), 200);
  });

  test('reports charges it cannot price', () {
    final result = total([
      item(Day(2026, 12, 28), null),
      item(Day(2026, 12, 29), 1000, currency: 'USD'),
    ], december);
    expect(result.leftToPay, 0);
    expect(result.unknownCharges, 2);
  });

  test('converts other currencies with the typed rate', () {
    final dollars = item(Day(2026, 12, 28), 1099, currency: 'USD', rate: 84.5);
    expect(total([dollars], december).leftToPay, 92866);
  });

  test('a past payment keeps the rate it was paid at', () {
    final result = total([], december, [
      payment(Day(2026, 12, 1), 1000, currency: 'USD', rate: 80),
    ]);
    expect(result.alreadyPaid, 80000);
  });

  test('handles currencies without two decimals', () {
    expect(
      convert(1000, currency: 'JPY', target: 'INR', rate: 0.55),
      closeTo(55000, 0.001),
    );
    expect(
      convert(1500, currency: 'KWD', target: 'INR', rate: 270),
      closeTo(40500, 0.001),
    );
  });

  test('averages every cycle over a month', () {
    expect(
      averagePerMonth([
        item(december, 120000, cycle: BillingCycle.annual),
        item(december, 60000, cycle: BillingCycle.semiAnnual),
        item(december, 30000, cycle: BillingCycle.quarterly),
        item(december, 10000),
      ], currency: 'INR'),
      40000,
    );
    expect(
      averagePerMonth([
        item(december, 1200, cycle: BillingCycle.weekly),
      ], currency: 'INR'),
      5214,
    );
  });
}
