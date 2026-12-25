import 'dart:math';

import '../../core/day.dart';

enum CycleUnit { day, month }

/// How often a subscription renews, such as every 3 months or every 28 days.
class BillingCycle {
  const BillingCycle(this.unit, this.count) : assert(count > 0);

  static const weekly = BillingCycle(CycleUnit.day, 7);
  static const monthly = BillingCycle(CycleUnit.month, 1);
  static const quarterly = BillingCycle(CycleUnit.month, 3);
  static const semiAnnual = BillingCycle(CycleUnit.month, 6);
  static const annual = BillingCycle(CycleUnit.month, 12);

  final CycleUnit unit;
  final int count;

  /// The renewal after [date].
  ///
  /// [billingDay] is the day of the month the plan is billed on. A plan billed
  /// on the 31st falls on the last day of shorter months and then returns to
  /// the 31st, which [date] alone could not tell us.
  Day next(Day date, {required int billingDay}) {
    if (unit == CycleUnit.day) return date.addDays(count);
    final months = date.year * 12 + (date.month - 1) + count;
    final year = months ~/ 12;
    final month = months % 12 + 1;
    final lastDay = DateTime.utc(year, month + 1, 0).day;
    return Day(year, month, min(billingDay, lastDay));
  }

  /// The first renewal on or after [target], counting on from [date].
  Day firstOnOrAfter(Day target, Day date, {required int billingDay}) {
    var result = date;
    while (result < target) {
      result = next(result, billingDay: billingDay);
    }
    return result;
  }

  /// How many renewals an average month holds.
  double get renewalsPerMonth =>
      unit == CycleUnit.month ? 1 / count : 365 / 12 / count;

  @override
  bool operator ==(Object other) =>
      other is BillingCycle && unit == other.unit && count == other.count;

  @override
  int get hashCode => Object.hash(unit, count);

  @override
  String toString() => 'every $count ${unit.name}(s)';
}
