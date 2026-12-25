import '../../core/day.dart';
import 'billing_cycle.dart';

enum SubscriptionStatus {
  trial,
  active,
  paused,
  cancelled,
  expired;

  /// Whether it will charge again if nothing changes.
  bool get isLive => this == trial || this == active;
}

/// The parts of a subscription that decide what happens when its date comes.
class Schedule {
  const Schedule({
    required this.status,
    required this.autoRenew,
    required this.nextDate,
    required this.cycle,
    required this.billingDay,
    this.resumeDate,
  });

  final SubscriptionStatus status;
  final bool autoRenew;

  /// Next renewal, the end of a trial, or the last day of a cancelled plan.
  final Day nextDate;
  final BillingCycle cycle;
  final int billingDay;

  /// When a paused subscription starts again, if known.
  final Day? resumeDate;

  /// Whether the app should ask "Did you renew?".
  bool needsConfirmation(Day today) =>
      status.isLive && !autoRenew && nextDate <= today;

  Day get _following => cycle.next(nextDate, billingDay: billingDay);

  Schedule _with({SubscriptionStatus? status, Day? nextDate}) => Schedule(
    status: status ?? this.status,
    autoRenew: autoRenew,
    nextDate: nextDate ?? this.nextDate,
    cycle: cycle,
    billingDay: billingDay,
  );

  /// Applies everything that happened up to [today] while the app was closed.
  ///
  /// A renewal due today is left alone until tomorrow, so it still shows as
  /// due on the day itself.
  Renewal catchUp(Day today) {
    switch (status) {
      case SubscriptionStatus.expired:
        return Renewal(this);
      case SubscriptionStatus.cancelled:
        return Renewal(
          nextDate < today ? _with(status: SubscriptionStatus.expired) : this,
        );
      case SubscriptionStatus.paused:
        final resumeOn = resumeDate;
        if (resumeOn == null || resumeOn > today) return Renewal(this);
        return resume(resumeOn).catchUp(today);
      case SubscriptionStatus.trial:
      case SubscriptionStatus.active:
        if (!autoRenew) return Renewal(this);
        final paid = <Day>[];
        var schedule = this;
        while (schedule.nextDate < today) {
          final renewal = schedule.renew();
          paid.addAll(renewal.paidOn);
          schedule = renewal.schedule;
        }
        return Renewal(schedule, paid);
    }
  }

  /// One renewal was paid. A trial becomes a normal subscription.
  Renewal renew() => Renewal(
    _with(status: SubscriptionStatus.active, nextDate: _following),
    [nextDate],
  );

  /// Moves to the next date without a payment.
  Schedule skip() => _with(nextDate: _following);

  /// Makes it active again from [from], without inventing payments for the
  /// time in between.
  Schedule resume(Day from) => _with(
    status: SubscriptionStatus.active,
    nextDate: cycle.firstOnOrAfter(from, nextDate, billingDay: billingDay),
  );

  /// Moves an automatic date that is already in the past to the next one still
  /// to come, without payments. Used when a subscription is typed in. A trial
  /// that has already ended becomes active.
  Schedule withoutPastDates(Day today) =>
      status.isLive && autoRenew && nextDate < today ? resume(today) : this;
}

/// A new schedule and the dates that were paid on the way to it.
class Renewal {
  const Renewal(this.schedule, [this.paidOn = const []]);

  final Schedule schedule;
  final List<Day> paidOn;
}
