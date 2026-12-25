import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/choice_wrap.dart';
import '../../core/section_title.dart';
import '../../data/database.dart';
import '../../data/lists_store.dart';
import '../../data/providers.dart';
import '../lists/list_text.dart';
import 'billing_cycle.dart';
import 'labels.dart';
import 'renewal.dart';
import 'subscription_item.dart';

/// What the list is narrowed to. Null means any.
class SubscriptionFilter {
  const SubscriptionFilter({
    this.status,
    this.cycle,
    this.categoryId,
    this.flairId,
    this.paymentMethodId,
  });

  final SubscriptionStatus? status;
  final BillingCycle? cycle;
  final int? categoryId;
  final int? flairId;
  final int? paymentMethodId;

  int get count =>
      [status, cycle, categoryId, flairId, paymentMethodId].nonNulls.length;

  bool matches(SubscriptionItem item) =>
      (status == null || item.data.status == status) &&
      (cycle == null || item.data.cycle == cycle) &&
      (categoryId == null || item.data.categoryId == categoryId) &&
      (flairId == null || item.flairs.any((f) => f.id == flairId)) &&
      (paymentMethodId == null || item.data.paymentMethodId == paymentMethodId);
}

/// Returns the new filter, or null if the sheet was closed.
Future<SubscriptionFilter?> showFilterSheet(
  BuildContext context,
  SubscriptionFilter current,
) => showModalBottomSheet<SubscriptionFilter>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _FilterSheet(current),
);

class _FilterSheet extends ConsumerStatefulWidget {
  const _FilterSheet(this.current);

  final SubscriptionFilter current;

  @override
  ConsumerState<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<_FilterSheet> {
  late var _status = widget.current.status;
  late var _cycle = widget.current.cycle;
  late final _entries = <ListKind, int?>{
    ListKind.category: widget.current.categoryId,
    ListKind.flair: widget.current.flairId,
    ListKind.paymentMethod: widget.current.paymentMethodId,
  };

  SubscriptionFilter get _filter => SubscriptionFilter(
    status: _status,
    cycle: _cycle,
    categoryId: _entries[ListKind.category],
    flairId: _entries[ListKind.flair],
    paymentMethodId: _entries[ListKind.paymentMethod],
  );

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(subscriptionItemsProvider).value ?? const [];
    // Only cycles in use, so custom ones can be found too.
    final cycles = {for (final item in items) item.data.cycle}.toList()
      ..sort((a, b) => b.renewalsPerMonth.compareTo(a.renewalsPerMonth));
    final matching = items.where(_filter.matches).length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _group(
                  'Status',
                  {for (final s in SubscriptionStatus.values) s: s.label},
                  _status,
                  (value) => _status = value,
                ),
                _group(
                  'Cycle',
                  {for (final c in cycles) c: c.label},
                  _cycle,
                  (value) => _cycle = value,
                ),
                for (final kind in ListKind.values)
                  _group(
                    kind.title,
                    {
                      for (final entry
                          in ref.watch(listEntriesProvider(kind)).value ??
                              const <ListEntry>[])
                        if (entry.usedBy > 0) entry.id!: entry.name,
                    },
                    _entries[kind],
                    (value) => _entries[kind] = value,
                  ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () =>
                      Navigator.pop(context, const SubscriptionFilter()),
                  child: const Text('Clear'),
                ),
              ),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.pop(context, _filter),
                  child: Text('Show $matching'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _group<T extends Object>(
    String title,
    Map<T, String> options,
    T? selected,
    void Function(T?) change,
  ) {
    if (options.isEmpty) return const SizedBox();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title),
          ChoiceWrap(
            children: [
              for (final MapEntry(key: value, value: label) in options.entries)
                ChoiceChip(
                  label: Text(label),
                  selected: value == selected,
                  onSelected: (on) => setState(() => change(on ? value : null)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
