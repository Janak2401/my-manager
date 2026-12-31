import 'dart:math';

import '../../core/day.dart';
import '../../core/day_format.dart';
import '../../data/database.dart';
import '../subscriptions/labels.dart';
import '../subscriptions/renewal.dart';
import '../subscriptions/subscription_item.dart';

/// One notification to show at a set time.
typedef Reminder = ({int id, DateTime at, String title, String body});

/// How far ahead renewals are planned. The app plans again each time it opens.
const _daysAhead = 90;

/// Android allows an app 500 alarms.
const _most = 400;

/// How late the phone may deliver a reminder to save battery.
const _maxDelay = Duration(minutes: 90);

/// Every reminder still to come after [now], soonest first. It includes ones
/// from the last [_maxDelay], which may still be on their way.
///
/// Each subscription gets at least its next one, however far away, so a yearly
/// plan is covered even if the app stays closed for months.
List<Reminder> planReminders(
  Iterable<SubscriptionItem> items, {
  required int minuteOfDay,
  required DayFormat dates,
  required DateTime now,
}) {
  final all = [
    for (final item in items) ..._remindersFor(item, minuteOfDay, dates, now),
  ]..sort((a, b) => a.at.compareTo(b.at));
  return all.sublist(0, min(all.length, _most));
}

Iterable<Reminder> _remindersFor(
  SubscriptionItem item,
  int minuteOfDay,
  DayFormat dates,
  DateTime now,
) {
  final data = item.data;
  // One per day at most: a weekly plan's "7 days before" is also the day the
  // current week renews, and the nearer renewal matters more.
  final byDate = <Day, Reminder>{};

  void add(Day due, int daysBefore, String title, String body) {
    final date = due.addDays(-daysBefore);
    final at = DateTime(
      date.year,
      date.month,
      date.day,
      minuteOfDay ~/ 60,
      minuteOfDay % 60,
    );
    if (at.isBefore(now.subtract(_maxDelay))) return;
    byDate.putIfAbsent(
      date,
      () => (id: _id(data.id, date), at: at, title: title, body: body),
    );
  }

  if (data.status == SubscriptionStatus.cancelled) {
    add(
      data.nextDate,
      1,
      '${data.name} ends tomorrow',
      'You cancelled it. You can use it until ${dates.format(data.nextDate)}.',
    );
    return byDate.values;
  }

  final resumeOn = data.resumeDate;
  final Schedule schedule;
  if (data.status.isLive) {
    schedule = data.schedule;
  } else if (data.status == SubscriptionStatus.paused && resumeOn != null) {
    schedule = data.schedule.resume(resumeOn);
  } else {
    return const [];
  }
  if (item.reminderDays.isEmpty) return const [];

  final horizon = Day.of(now).addDays(_daysAhead);
  var due = schedule.nextDate;
  var isTrial = schedule.status == SubscriptionStatus.trial;
  while (due <= horizon || !byDate.values.any((r) => r.at.isAfter(now))) {
    for (final days in item.reminderDays) {
      add(
        due,
        days,
        _title(data, isTrial, days),
        _body(data, dates.format(due)),
      );
    }
    // Whether a manual plan goes on after this date is not known yet.
    if (!schedule.autoRenew) break;
    due = schedule.cycle.next(due, billingDay: schedule.billingDay);
    isTrial = false;
  }
  return byDate.values;
}

/// What to change on the phone, where [waiting] are the ids it still has.
///
/// A reminder whose time has passed is either shown already, or late and still
/// waiting. Both are left alone.
({List<int> cancel, List<Reminder> schedule}) reminderChanges(
  List<Reminder> plan, {
  required Set<int> waiting,
  required DateTime now,
}) => (
  cancel: waiting.difference({for (final r in plan) r.id}).toList(),
  schedule: [
    for (final r in plan)
      if (r.at.isAfter(now)) r,
  ],
);

String _title(Subscription data, bool isTrial, int days) {
  final what = isTrial
      ? 'trial ends'
      : data.autoRenew
      ? 'renews'
      : 'expires';
  final when = switch (days) {
    0 => 'today',
    1 => 'tomorrow',
    _ => 'in $days days',
  };
  return '${data.name} $what $when';
}

String _body(Subscription data, String date) {
  final hasPrice = data.price != null;
  if (data.autoRenew) {
    return hasPrice
        ? '${data.priceText} will be charged on $date.'
        : 'It will be charged on $date.';
  }
  return 'Renew it by $date to keep it'
      '${hasPrice ? ' (${data.priceText})' : ''}.';
}

/// The same reminder keeps its id each time the plan is made, and never takes
/// over a notification still showing for another day.
int _id(int subscriptionId, Day date) =>
    (subscriptionId * 40000 + Day(2020, 1, 1).daysUntil(date)) & 0x7fffffff;
