import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/day.dart';
import '../../core/day_format.dart';
import '../../core/run_action.dart';
import '../../data/providers.dart';

class DateFormatTile extends ConsumerWidget {
  const DateFormatTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(dayFormatProvider);
    final today = ref.watch(todayProvider);
    return ListTile(
      title: const Text('Date format'),
      subtitle: Text(_describe(current, today)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _change(context, ref, current, today),
    );
  }

  /// Today in that format, with the order spelled out where it is unclear.
  String _describe(DayFormat format, Day today) => format == DayFormat.monthName
      ? format.format(today)
      : '${format.format(today)} (${format.hint})';

  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    DayFormat current,
    Day today,
  ) async {
    final picked = await showDialog<DayFormat>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Date format'),
        children: [
          for (final format in DayFormat.values)
            SimpleDialogOption(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              onPressed: () => Navigator.pop(context, format),
              child: Text(
                _describe(format, today),
                style: TextStyle(
                  fontWeight: format == current ? FontWeight.w700 : null,
                ),
              ),
            ),
        ],
      ),
    );
    if (picked == null || picked == current || !context.mounted) return;
    await runAction(
      context,
      () => saveDayFormat(ref.read(databaseProvider), picked),
      'Date format changed',
    );
  }
}
