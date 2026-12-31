import '../../core/day.dart';
import '../../core/day_format.dart';
import '../../core/format.dart';
import '../../data/database.dart';
import 'billing_cycle.dart';
import 'renewal.dart';

final presetCycles = {
  BillingCycle.weekly: 'Weekly',
  BillingCycle.monthly: 'Monthly',
  BillingCycle.quarterly: 'Quarterly',
  BillingCycle.semiAnnual: 'Semi-annual',
  BillingCycle.annual: 'Annual',
};

extension CycleLabel on BillingCycle {
  String get label =>
      presetCycles[this] ??
      (count == 1 ? 'Every ${unit.name}' : 'Every $count ${unit.name}s');
}

extension StatusLabel on SubscriptionStatus {
  String get label => switch (this) {
    SubscriptionStatus.trial => 'Trial',
    SubscriptionStatus.active => 'Active',
    SubscriptionStatus.paused => 'Paused',
    SubscriptionStatus.cancelled => 'Cancelled',
    SubscriptionStatus.expired => 'Expired',
  };
}

String reminderLabel(int daysBefore) => switch (daysBefore) {
  0 => 'On the day',
  1 => '1 day before',
  _ => '$daysBefore days before',
};

extension SubscriptionText on Subscription {
  String get priceText {
    final amount = price;
    return amount == null ? 'No price' : formatMoney(amount, currency);
  }

  /// Short text about its date, for lists.
  String whenText(Day today, DayFormat dates) => switch (status) {
    SubscriptionStatus.paused =>
      resumeDate == null
          ? 'No renewal'
          : 'Resumes ${dates.format(resumeDate!)}',
    SubscriptionStatus.cancelled => 'Ends ${dates.format(nextDate)}',
    SubscriptionStatus.expired => 'Ended ${dates.format(nextDate)}',
    _ => relativeDay(nextDate, today),
  };
}
