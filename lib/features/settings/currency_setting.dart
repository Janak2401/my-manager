import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../data/providers.dart';
import '../subscriptions/subscription_item.dart';

class CurrencyTile extends ConsumerWidget {
  const CurrencyTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(settingsProvider).value?.defaultCurrency;
    return ListTile(
      title: const Text('Default currency'),
      subtitle: Text(current == null ? '' : _name(current)),
      trailing: const Icon(Icons.chevron_right),
      onTap: current == null ? null : () => _change(context, ref, current),
    );
  }

  String _name(String code) => '${currencies[code]?.$2 ?? code} ($code)';

  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    String current,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final picked = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Default currency'),
        children: [
          for (final code in currencies.keys)
            SimpleDialogOption(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              onPressed: () => Navigator.pop(context, code),
              child: Text(
                _name(code),
                style: TextStyle(
                  fontWeight: code == current ? FontWeight.w700 : null,
                ),
              ),
            ),
        ],
      ),
    );
    if (picked == null || picked == current || !context.mounted) return;

    // Without any amounts there is nothing to convert.
    final hasItems =
        ref.read(subscriptionItemsProvider).value?.isNotEmpty ?? true;
    var oldPerNew = 1.0;
    if (hasItems) {
      final typed = await showDialog<double>(
        context: context,
        builder: (_) => _RateDialog(from: current, to: picked),
      );
      if (typed == null) return;
      oldPerNew = typed;
    }
    try {
      await ref
          .read(subscriptionStoreProvider)
          .changeDefaultCurrency(picked, rate: 1 / oldPerNew);
      messenger.showSnackBar(
        SnackBar(content: Text('Default currency is now $picked')),
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save. Try again.')),
      );
    }
  }
}

/// Asks how much of the old currency one unit of the new one costs.
class _RateDialog extends StatefulWidget {
  const _RateDialog({required this.from, required this.to});

  final String from;
  final String to;

  @override
  State<_RateDialog> createState() => _RateDialogState();
}

class _RateDialogState extends State<_RateDialog> {
  final _rate = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _rate.dispose();
    super.dispose();
  }

  void _save() {
    final rate = double.tryParse(_rate.text.trim());
    if (rate == null || !rate.isFinite || rate <= 0) {
      setState(() => _error = 'Enter a number above 0');
    } else {
      Navigator.pop(context, rate);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: Text('Change to ${widget.to}'),
    content: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Prices stay in their own currency. The app needs a rate to add '
          'them up.',
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _rate,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: '1 ${widget.to} in ${widget.from}',
            errorText: _error,
          ),
          onSubmitted: (_) => _save(),
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Go back'),
      ),
      TextButton(onPressed: _save, child: const Text('Change')),
    ],
  );
}
