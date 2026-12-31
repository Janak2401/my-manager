import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/day.dart';
import '../../core/run_action.dart';
import '../../core/section_title.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../backup/backup_screen.dart';
import '../reminders/reminder_plan.dart';
import '../reminders/reminder_service.dart';
import '../subscriptions/subscription_form.dart';
import '../subscriptions/subscription_item.dart';

/// Renewals to confirm, missing prices, blocked reminders and old backups. Shows nothing if all is well.
class AttentionCard extends ConsumerWidget {
  const AttentionCard(this.items, {super.key});

  /// Days between nudges to back up.
  static const _backupEvery = 30;

  final List<SubscriptionItem> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final dates = ref.watch(dayFormatProvider);
    final store = ref.read(subscriptionStoreProvider);
    final settings = ref.watch(settingsProvider).requireValue;
    final lastBackup = settings.lastBackupAt;
    final backupAge = lastBackup == null
        ? _backupEvery
        : Day.of(lastBackup).daysUntil(today);
    final remindersBlocked =
        ref.watch(remindersAllowedProvider).value == false &&
        planReminders(
          items,
          minuteOfDay: settings.reminderMinute,
          dates: dates,
          now: DateTime.now(),
        ).isNotEmpty;
    final byDate = [...items]
      ..sort((a, b) => a.data.nextDate.compareTo(b.data.nextDate));
    final rows = [
      for (final SubscriptionItem(:data) in byDate)
        if (data.schedule.needsConfirmation(today))
          _AttentionRow(
            title: 'Did you renew ${data.name}?',
            note: data.nextDate == today
                ? 'Ends today'
                : 'Ended ${dates.format(data.nextDate)}',
            actions: [
              FilledButton.tonal(
                onPressed: () => runAction(
                  context,
                  () => store.declineRenewal(data.id),
                  '${data.name} moved to Expired',
                ),
                child: const Text('No'),
              ),
              FilledButton.tonal(
                onPressed: () => runAction(
                  context,
                  () => store.confirmRenewal(data.id, due: data.nextDate),
                  'Payment logged for ${data.name}',
                ),
                child: const Text('Yes'),
              ),
            ],
          ),
      for (final item in byDate)
        if (item.data.status.isLive && item.data.price == null)
          _AttentionRow(
            title: '${item.data.name} has no price',
            note: 'Totals leave it out',
            actions: [
              FilledButton.tonal(
                onPressed: () => openSubscriptionForm(context, item: item),
                child: const Text('Add price'),
              ),
            ],
          ),
      if (remindersBlocked)
        _AttentionRow(
          title: 'Notifications are off',
          note: 'Reminders cannot reach you',
          actions: [
            FilledButton.tonal(
              onPressed: () => turnOnReminders(ref),
              child: const Text('Turn on'),
            ),
          ],
        ),
      if (items.isNotEmpty && backupAge >= _backupEvery)
        _AttentionRow(
          title: lastBackup == null
              ? 'No backup yet'
              : 'Last backup was $backupAge days ago',
          note: 'Your data may only be on this phone',
          actions: [
            FilledButton.tonal(
              onPressed: () => openBackupScreen(context),
              child: const Text('Back up'),
            ),
          ],
        ),
    ];
    if (rows.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionTitle('Needs attention'),
          Card(
            child: Column(
              children: [
                for (final (index, row) in rows.indexed) ...[
                  if (index > 0) const Divider(height: 1),
                  row,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AttentionRow extends StatelessWidget {
  const _AttentionRow({
    required this.title,
    required this.note,
    required this.actions,
  });

  final String title;
  final String note;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(14),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(
                note,
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        for (final action in actions) ...[const SizedBox(width: 8), action],
      ],
    ),
  );
}
