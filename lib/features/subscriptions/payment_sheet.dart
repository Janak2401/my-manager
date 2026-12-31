import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/confirm.dart';
import '../../core/day.dart';
import '../../core/format.dart';
import '../../core/keyboard.dart';
import '../../core/pick_day.dart';
import '../../data/database.dart';
import '../../data/providers.dart';

/// Corrects or removes a logged payment.
Future<void> showPaymentSheet(BuildContext context, Payment payment) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _PaymentSheet(payment),
    );

class _PaymentSheet extends ConsumerStatefulWidget {
  const _PaymentSheet(this.payment);

  final Payment payment;

  @override
  ConsumerState<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends ConsumerState<_PaymentSheet> {
  late final _amount = TextEditingController(
    text: widget.payment.amount == null
        ? null
        : amountText(widget.payment.amount!, widget.payment.currency),
  );
  late Day _date = widget.payment.date;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    closeKeyboard();
    final today = ref.read(todayProvider);
    final picked = await pickDay(
      context,
      format: ref.read(dayFormatProvider),
      initial: _date,
      first: Day(2000, 1, 1),
      last: _date > today ? _date : today,
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _save() async {
    final text = _amount.text.trim();
    final amount = parseAmount(text, widget.payment.currency);
    if (text.isNotEmpty && amount == null) {
      setState(() => _error = 'Enter an amount like 199 or 199.50');
      return;
    }
    await _finish(
      () => ref
          .read(subscriptionStoreProvider)
          .correctPayment(widget.payment.id, date: _date, amount: amount),
    );
  }

  Future<void> _remove() async {
    final yes = await confirm(
      context,
      title: 'Remove this payment?',
      message: 'It no longer counts in your totals. The renewal date stays.',
      yes: 'Remove',
      no: 'Keep it',
      destructive: true,
    );
    if (!yes || !mounted) return;
    await _finish(
      () =>
          ref.read(subscriptionStoreProvider).removePayment(widget.payment.id),
    );
  }

  Future<void> _finish(Future<void> Function() action) async {
    final navigator = Navigator.of(context);
    try {
      await action();
      navigator.pop();
    } catch (_) {
      if (mounted) setState(() => _error = 'Could not save. Try again.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Correct payment',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Amount in ${widget.payment.currency}',
              errorText: _error,
            ),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
          const SizedBox(height: 16),
          InkWell(
            onTap: _pickDate,
            child: InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Paid on',
                suffixIcon: Icon(Icons.calendar_today_outlined),
              ),
              child: Text(ref.watch(dayFormatProvider).format(_date)),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(onPressed: _save, child: const Text('Save')),
          const SizedBox(height: 8),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: _remove,
            child: const Text('Remove payment'),
          ),
        ],
      ),
    );
  }
}
