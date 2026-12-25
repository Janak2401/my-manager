import '../../core/day.dart';
import '../../core/money.dart';
import '../../data/database.dart';

/// What one calendar month costs, in the default currency.
class MonthTotal {
  const MonthTotal({
    required this.leftToPay,
    required this.alreadyPaid,
    required this.unknownCharges,
  });

  final int leftToPay;
  final int alreadyPaid;

  /// Charges still to come that have no price, or no exchange rate.
  final int unknownCharges;
}

/// Totals for the month that contains [month].
///
/// Only trials and active subscriptions have charges to come. A manual renewal
/// counts in the month it falls in until it is confirmed.
MonthTotal monthTotal({
  required Iterable<Subscription> subscriptions,
  required Iterable<Payment> payments,
  required Day month,
  required String currency,
}) {
  final start = Day(month.year, month.month, 1);
  var left = 0.0;
  var paid = 0.0;
  var unknown = 0;

  for (final item in subscriptions.where((s) => s.status.isLive)) {
    final value = _value(item.price, item.currency, item.rate, currency);
    var date = item.cycle.firstOnOrAfter(
      start,
      item.nextDate,
      billingDay: item.billingDay,
    );
    while (date.isSameMonth(start)) {
      if (value == null) {
        unknown++;
      } else {
        left += value;
      }
      date = item.cycle.next(date, billingDay: item.billingDay);
    }
  }
  for (final payment in payments.where((p) => p.date.isSameMonth(start))) {
    paid +=
        _value(payment.amount, payment.currency, payment.rate, currency) ?? 0;
  }

  return MonthTotal(
    leftToPay: left.round(),
    alreadyPaid: paid.round(),
    unknownCharges: unknown,
  );
}

/// Yearly plans divided by 12, quarterly by 3, and so on, added together.
int averagePerMonth(
  Iterable<Subscription> subscriptions, {
  required String currency,
}) {
  var total = 0.0;
  for (final item in subscriptions.where((s) => s.status.isLive)) {
    final value = _value(item.price, item.currency, item.rate, currency);
    if (value != null) total += value * item.cycle.renewalsPerMonth;
  }
  return total.round();
}

double? _value(int? amount, String from, double? rate, String to) =>
    amount == null
    ? null
    : convert(amount, currency: from, target: to, rate: rate);
