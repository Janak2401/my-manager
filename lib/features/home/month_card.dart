import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/day.dart';
import '../../core/format.dart';
import '../../core/hero_card.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../subscriptions/subscription_item.dart';
import '../subscriptions/totals.dart';

/// What this month still costs, with arrows to look up to a year ahead.
class MonthCard extends ConsumerStatefulWidget {
  const MonthCard(this.items, {super.key});

  final List<SubscriptionItem> items;

  @override
  ConsumerState<MonthCard> createState() => _MonthCardState();
}

class _MonthCardState extends ConsumerState<MonthCard> {
  static const _monthsAhead = 11;

  /// Months from now, so it stays right when a new month starts.
  int _offset = 0;

  @override
  Widget build(BuildContext context) {
    final currency = ref.watch(settingsProvider).requireValue.defaultCurrency;
    final today = ref.watch(todayProvider);
    final month = Day.of(DateTime(today.year, today.month + _offset));
    final subscriptions = [for (final item in widget.items) item.data];
    final total = monthTotal(
      subscriptions: subscriptions,
      payments: ref.watch(allPaymentsProvider).value ?? const <Payment>[],
      month: month,
      currency: currency,
    );
    final average = averagePerMonth(subscriptions, currency: currency);
    final label = _offset == 0
        ? 'Left to pay in ${DateFormat.MMMM().format(month.local)}'
        : 'Due in ${DateFormat.yMMMM().format(month.local)}';
    final notes = [
      if (total.alreadyPaid > 0)
        '${formatMoney(total.alreadyPaid, currency)} already paid',
      if (total.unknownCharges > 0)
        '${total.unknownCharges} more with no price',
    ];

    return HeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _arrow(
                Icons.chevron_left,
                'Previous month',
                _offset > 0 ? () => setState(() => _offset--) : null,
              ),
              Expanded(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _arrow(
                Icons.chevron_right,
                'Next month',
                _offset < _monthsAhead ? () => setState(() => _offset++) : null,
              ),
            ],
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formatMoney(total.leftToPay, currency),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 44,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            notes.isNotEmpty
                ? notes.join(', ')
                : total.leftToPay == 0
                ? 'Nothing due'
                : '',
            style: const TextStyle(color: HeroCard.softText),
          ),
          const Divider(height: 28, color: Color(0xFF3A4A70)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Text(
                  'Average per month',
                  style: TextStyle(color: HeroCard.softText),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    formatMoney(average, currency),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _arrow(IconData icon, String tooltip, VoidCallback? onPressed) =>
      IconButton(
        icon: Icon(icon),
        tooltip: tooltip,
        color: Colors.white,
        disabledColor: Colors.white30,
        onPressed: onPressed,
      );
}
