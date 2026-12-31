import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/day.dart';
import '../../core/empty_message.dart';
import '../../core/section_title.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../subscriptions/labels.dart';
import '../subscriptions/renewal.dart';
import '../subscriptions/subscription_details.dart';
import '../subscriptions/subscription_form.dart';
import '../subscriptions/subscription_item.dart';
import 'attention_card.dart';
import 'month_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key, required this.onSeeAll});

  /// Opens the full list of subscriptions.
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loaded = ref.watch(subscriptionItemsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: FilledButton.icon(
              onPressed: () => openSubscriptionForm(context),
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ),
        ],
      ),
      body: switch (loaded) {
        AsyncValue(:final value?) when value.isEmpty => const EmptyMessage(
          'Your totals and next renewals show here once you add a '
          'subscription.',
        ),
        AsyncValue(:final value?) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            MonthCard(value),
            AttentionCard(value),
            const SizedBox(height: 12),
            _NextRenewals(
              value,
              today: ref.watch(todayProvider),
              onSeeAll: onSeeAll,
            ),
          ],
        ),
        AsyncValue(hasError: true) => const EmptyMessage(
          'Could not load your subscriptions.',
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _NextRenewals extends StatelessWidget {
  const _NextRenewals(
    this.items, {
    required this.today,
    required this.onSeeAll,
  });

  static const _shown = 4;

  final List<SubscriptionItem> items;
  final Day today;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    // The ones waiting for an answer are listed under Needs attention.
    final next =
        items
            .where(
              (item) =>
                  item.data.status.isLive &&
                  !item.data.schedule.needsConfirmation(today),
            )
            .toList()
          ..sort((a, b) => a.data.nextDate.compareTo(b.data.nextDate));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 8),
                child: SectionTitle('Next renewals'),
              ),
            ),
            TextButton(onPressed: onSeeAll, child: const Text('See all')),
          ],
        ),
        Card(
          child: next.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No renewals coming up.'),
                )
              : Column(
                  children: [
                    for (final (index, item) in next.take(_shown).indexed) ...[
                      if (index > 0) const Divider(height: 1),
                      _RenewalRow(item, today: today),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}

class _RenewalRow extends ConsumerWidget {
  const _RenewalRow(this.item, {required this.today});

  final SubscriptionItem item;
  final Day today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = item.data;
    final scheme = Theme.of(context).colorScheme;
    const strong = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
    return InkWell(
      onTap: () => openSubscriptionDetails(context, data.id),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              constraints: const BoxConstraints(minWidth: 46),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    '${data.nextDate.day}',
                    style: const TextStyle(
                      fontSize: 19,
                      height: 1.15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    DateFormat.MMM().format(data.nextDate.local),
                    style: TextStyle(
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.name, style: strong),
                  Text(
                    [
                      if (data.status == SubscriptionStatus.trial) 'Trial ends',
                      data.whenText(today, ref.watch(dayFormatProvider)),
                      ?item.paymentMethod?.name,
                    ].join(' · '),
                    style: TextStyle(
                      fontSize: 13,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 150),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(data.priceText, style: strong),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
