import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/day.dart';
import '../../core/empty_message.dart';
import '../../core/keyboard.dart';
import '../../core/money.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../lists/entry_mark.dart';
import 'filter_sheet.dart';
import 'labels.dart';
import 'renewal.dart';
import 'status_badge.dart';
import 'subscription_details.dart';
import 'subscription_form.dart';
import 'subscription_item.dart';

enum SubscriptionSort {
  date('Next renewal'),
  price('Price'),
  name('Name');

  const SubscriptionSort(this.label);

  final String label;
}

class SubscriptionsScreen extends ConsumerStatefulWidget {
  const SubscriptionsScreen({super.key});

  @override
  ConsumerState<SubscriptionsScreen> createState() =>
      _SubscriptionsScreenState();
}

class _SubscriptionsScreenState extends ConsumerState<SubscriptionsScreen> {
  final _search = TextEditingController();
  var _filter = const SubscriptionFilter();
  var _sort = SubscriptionSort.date;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clear() => setState(() {
    _search.clear();
    _filter = const SubscriptionFilter();
  });

  List<SubscriptionItem> _visible(List<SubscriptionItem> items) {
    final query = _search.text.trim().toLowerCase();
    final currency = ref.watch(settingsProvider).value?.defaultCurrency;

    // Renewing first, then cancelled, then the ones that cost nothing.
    int rank(Subscription s) => s.status.isLive
        ? 0
        : s.status == SubscriptionStatus.cancelled
        ? 1
        : 2;
    double cost(Subscription s) => s.price == null || currency == null
        ? -1
        : convert(
                s.price!,
                currency: s.currency,
                target: currency,
                rate: s.rate,
              ) ??
              -1;
    int byName(Subscription a, Subscription b) =>
        a.name.toLowerCase().compareTo(b.name.toLowerCase());

    return items
        .where(
          (item) =>
              item.data.name.toLowerCase().contains(query) &&
              _filter.matches(item),
        )
        .toList()
      ..sort((first, second) {
        final (a, b) = (first.data, second.data);
        final order = switch (_sort) {
          SubscriptionSort.date =>
            rank(a) != rank(b)
                ? rank(a).compareTo(rank(b))
                : a.nextDate.compareTo(b.nextDate),
          SubscriptionSort.price => cost(b).compareTo(cost(a)),
          SubscriptionSort.name => 0,
        };
        return order != 0 ? order : byName(a, b);
      });
  }

  @override
  Widget build(BuildContext context) {
    final loaded = ref.watch(subscriptionItemsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Subscriptions'),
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
          'No subscriptions yet. Tap Add to enter your first one.',
        ),
        AsyncValue(:final value?) => _list(value),
        AsyncValue(hasError: true) => const EmptyMessage(
          'Could not load your subscriptions.',
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _list(List<SubscriptionItem> all) {
    final items = _visible(all);
    final today = ref.watch(todayProvider);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        TextField(
          controller: _search,
          onChanged: (_) => setState(() {}),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Search by name',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Theme.of(context).cardTheme.color,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilterChip(
              avatar: const Icon(Icons.filter_list),
              showCheckmark: false,
              label: Text(
                _filter.count == 0 ? 'Filter' : 'Filters: ${_filter.count}',
              ),
              selected: _filter.count > 0,
              onSelected: (_) async {
                closeKeyboard();
                final picked = await showFilterSheet(context, _filter);
                if (picked != null && mounted) setState(() => _filter = picked);
              },
            ),
            PopupMenuButton<SubscriptionSort>(
              tooltip: 'Change the order',
              initialValue: _sort,
              onSelected: (value) => setState(() => _sort = value),
              itemBuilder: (_) => [
                for (final sort in SubscriptionSort.values)
                  PopupMenuItem(value: sort, child: Text(sort.label)),
              ],
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 12,
                ),
                child: Text('Sort: ${_sort.label}'),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
          child: Text(
            '${items.length} of ${all.length}',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (items.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text('Nothing matches.'),
                  TextButton(
                    onPressed: _clear,
                    child: const Text('Clear search and filters'),
                  ),
                ],
              ),
            ),
          )
        else
          Card(
            child: Column(
              children: [
                for (final (index, item) in items.indexed) ...[
                  if (index > 0) const Divider(height: 1),
                  SubscriptionRow(item, today: today),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class SubscriptionRow extends ConsumerWidget {
  const SubscriptionRow(this.item, {super.key, required this.today});

  final SubscriptionItem item;
  final Day today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = item.data;
    final muted = TextStyle(
      fontSize: 13,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
    const strong = TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
    return InkWell(
      onTap: () {
        closeKeyboard();
        openSubscriptionDetails(context, data.id);
      },
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CategoryMark(item.category),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Text(data.name, style: strong)),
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
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            TextBadge(data.cycle.label),
                            if (data.status != SubscriptionStatus.active)
                              StatusBadge(data.status),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 150),
                        child: Text(
                          data.whenText(today, ref.watch(dayFormatProvider)),
                          textAlign: TextAlign.end,
                          style: muted,
                        ),
                      ),
                    ],
                  ),
                  if (item.flairs.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      children: [
                        for (final flair in item.flairs.take(2))
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              FlairDot(flair),
                              const SizedBox(width: 5),
                              Flexible(child: Text(flair.name, style: muted)),
                            ],
                          ),
                        if (item.flairs.length > 2)
                          Text('+${item.flairs.length - 2}', style: muted),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
