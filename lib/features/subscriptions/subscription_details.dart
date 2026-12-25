import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/confirm.dart';
import '../../core/day.dart';
import '../../core/empty_message.dart';
import '../../core/format.dart';
import '../../core/section_title.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../../data/subscription_store.dart';
import 'labels.dart';
import 'pause_dialog.dart';
import 'payment_sheet.dart';
import 'renewal.dart';
import 'status_badge.dart';
import 'subscription_form.dart';
import 'subscription_item.dart';

Future<void> openSubscriptionDetails(BuildContext context, int id) =>
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => SubscriptionDetails(id)));

enum _MenuAction { skip, delete }

class SubscriptionDetails extends ConsumerWidget {
  const SubscriptionDetails(this.id, {super.key});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref
        .watch(subscriptionItemsProvider)
        .value
        ?.where((i) => i.data.id == id)
        .firstOrNull;
    if (item == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyMessage('This subscription is no longer here.'),
      );
    }
    final data = item.data;
    final today = ref.watch(todayProvider);
    final reminders = ref.watch(reminderDaysProvider(id)).value ?? const [];
    final prices = ref.watch(priceChangesProvider(id)).value ?? const [];
    final payments = ref.watch(paymentsProvider(id)).value ?? const [];
    final store = ref.read(subscriptionStoreProvider);

    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () => openSubscriptionForm(
              context,
              item: item,
              reminderDays: reminders,
            ),
            child: const Text('Edit'),
          ),
          PopupMenuButton<_MenuAction>(
            onSelected: (action) => switch (action) {
              _MenuAction.skip => _skip(context, store, data),
              _MenuAction.delete => _delete(context, store, data),
            },
            itemBuilder: (_) => [
              if (data.status.isLive)
                const PopupMenuItem(
                  value: _MenuAction.skip,
                  child: Text('Skip next renewal'),
                ),
              const PopupMenuItem(
                value: _MenuAction.delete,
                child: Text('Delete'),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          Text(
            data.name,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              TextBadge(data.cycle.label),
              TextBadge(data.autoRenew ? 'Autopay' : 'Manual'),
              StatusBadge(data.status),
            ],
          ),
          const SizedBox(height: 16),
          _DateCard(data, today),
          if (data.schedule.needsConfirmation(today)) ...[
            const SizedBox(height: 16),
            _RenewedQuestion(
              data,
              onYes: () => _run(
                context,
                () => store.confirmRenewal(id),
                'Payment logged',
              ),
              onNo: () => _run(
                context,
                () => store.declineRenewal(id),
                '${data.name} moved to Expired',
              ),
            ),
          ],
          const SizedBox(height: 16),
          _Facts({
            'Price': data.priceText,
            if (data.rate != null) 'Exchange rate': formatRate(data.rate!),
            'Paid via': item.paymentMethod?.name ?? 'Not set',
            'Category': item.category?.name ?? 'Uncategorised',
            'Flairs': item.flairs.isEmpty
                ? 'None'
                : item.flairs.map((f) => f.name).join(', '),
            'Reminders': reminders.isEmpty
                ? 'Off'
                : reminders.map(reminderLabel).join(', '),
            if (data.notes.isNotEmpty) 'Notes': data.notes,
          }),
          const SizedBox(height: 24),
          const SectionTitle('Payments'),
          _Payments(payments),
          if (prices.length > 1) ...[
            const SizedBox(height: 24),
            const SectionTitle('Price history'),
            _Facts({
              for (final change in prices)
                'From ${formatDay(change.startDate)}': formatMoney(
                  change.price,
                  change.currency,
                ),
            }),
          ],
          const SizedBox(height: 24),
          _Actions(
            data,
            onPause: () => _pause(context, store, data, today),
            onResume: () => _run(
              context,
              () => store.resume(id, today: today),
              '${data.name} is active again',
            ),
            onCancel: () => _cancel(context, store, data),
          ),
        ],
      ),
    );
  }

  Future<bool> _run(
    BuildContext context,
    Future<void> Function() action,
    String message,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
      messenger.showSnackBar(SnackBar(content: Text(message)));
      return true;
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save. Try again.')),
      );
      return false;
    }
  }

  Future<void> _pause(
    BuildContext context,
    SubscriptionStore store,
    Subscription data,
    Day today,
  ) async {
    final choice = await showPauseDialog(context, data.name, today);
    if (choice == null || !context.mounted) return;
    await _run(
      context,
      () => store.pause(id, resumeOn: choice.resumeOn),
      '${data.name} paused',
    );
  }

  Future<void> _cancel(
    BuildContext context,
    SubscriptionStore store,
    Subscription data,
  ) async {
    final yes = await confirm(
      context,
      title: 'Mark ${data.name} cancelled?',
      message:
          'This only updates the app. Cancel with ${data.name} too, or you '
          'may still be charged. It stays listed as usable until '
          '${formatDay(data.nextDate)}.',
      yes: 'Mark cancelled',
      destructive: true,
    );
    if (!yes || !context.mounted) return;
    await _run(context, () => store.cancel(id), '${data.name} cancelled');
  }

  Future<void> _skip(
    BuildContext context,
    SubscriptionStore store,
    Subscription data,
  ) async {
    final next = data.schedule.skip().nextDate;
    final yes = await confirm(
      context,
      title: 'Skip this renewal?',
      message:
          'The date moves from ${formatDay(data.nextDate)} to '
          '${formatDay(next)}, and no payment is logged.',
      yes: 'Skip',
    );
    if (!yes || !context.mounted) return;
    await _run(
      context,
      () => store.skipRenewal(id),
      'Next renewal is ${formatDay(next)}',
    );
  }

  Future<void> _delete(
    BuildContext context,
    SubscriptionStore store,
    Subscription data,
  ) async {
    final yes = await confirm(
      context,
      title: 'Delete ${data.name}?',
      message:
          'This removes it and all its payments for good. To keep the '
          'history, mark it cancelled instead.',
      yes: 'Delete',
      no: 'Keep it',
      destructive: true,
    );
    if (!yes || !context.mounted) return;
    final navigator = Navigator.of(context);
    if (await _run(context, () => store.delete(id), '${data.name} deleted')) {
      navigator.pop();
    }
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard(this.data, this.today);

  final Subscription data;
  final Day today;

  @override
  Widget build(BuildContext context) {
    final (label, note) = switch (data.status) {
      SubscriptionStatus.paused => (
        'Paused. Date when paused',
        data.resumeDate == null
            ? 'No reminders, and not in your totals'
            : 'Resumes ${formatDay(data.resumeDate!)}',
      ),
      SubscriptionStatus.cancelled => (
        'You can use it until',
        'No more charges',
      ),
      SubscriptionStatus.expired => ('Ended on', 'Kept for your history'),
      final status => (
        status == SubscriptionStatus.trial
            ? 'Trial ends'
            : data.autoRenew
            ? 'Next renewal'
            : 'Expires',
        '${relativeDay(data.nextDate, today)}, '
            '${data.autoRenew ? 'charged automatically' : 'you renew it'}',
      ),
    };
    const soft = TextStyle(color: Color(0xFFC9D3EA));
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF17233F),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: soft),
            Text(
              formatDay(data.nextDate),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(note, style: soft),
          ],
        ),
      ),
    );
  }
}

class _RenewedQuestion extends StatelessWidget {
  const _RenewedQuestion(this.data, {required this.onYes, required this.onNo});

  final Subscription data;
  final VoidCallback onYes;
  final VoidCallback onNo;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Did you renew it?',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          TextButton(onPressed: onNo, child: const Text('No')),
          const SizedBox(width: 4),
          FilledButton(onPressed: onYes, child: const Text('Yes')),
        ],
      ),
    ),
  );
}

/// Rows with a label on the left and its value on the right.
class _Facts extends StatelessWidget {
  const _Facts(this.facts);

  final Map<String, String> facts;

  @override
  Widget build(BuildContext context) => Card(
    child: Column(
      children: [
        for (final (index, fact) in facts.entries.indexed) ...[
          if (index > 0) const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fact.key,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    fact.value,
                    textAlign: TextAlign.end,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    ),
  );
}

class _Payments extends StatelessWidget {
  const _Payments(this.payments);

  final List<Payment> payments;

  @override
  Widget build(BuildContext context) {
    if (payments.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('None logged yet.'),
        ),
      );
    }
    return Card(
      child: Column(
        children: [
          for (final (index, payment) in payments.indexed) ...[
            if (index > 0) const Divider(height: 1),
            ListTile(
              title: Text(formatDay(payment.date)),
              trailing: Text(
                payment.amount == null
                    ? 'No amount'
                    : formatMoney(payment.amount!, payment.currency),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => showPaymentSheet(context, payment),
            ),
          ],
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions(
    this.data, {
    required this.onPause,
    required this.onResume,
    required this.onCancel,
  });

  final Subscription data;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final live = data.status.isLive;
    return Row(
      children: [
        Expanded(
          child: live
              ? FilledButton.tonal(
                  onPressed: onPause,
                  child: const Text('Pause'),
                )
              : FilledButton(onPressed: onResume, child: const Text('Resume')),
        ),
        if (live || data.status == SubscriptionStatus.paused) ...[
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.errorContainer,
                foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
                minimumSize: const Size(64, 48),
              ),
              onPressed: onCancel,
              child: const Text('Mark cancelled'),
            ),
          ),
        ],
      ],
    );
  }
}
