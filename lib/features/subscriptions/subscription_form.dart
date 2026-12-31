import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/choice_wrap.dart';
import '../../core/confirm.dart';
import '../../core/day.dart';
import '../../core/format.dart';
import '../../core/keyboard.dart';
import '../../core/pick_day.dart';
import '../../core/section_title.dart';
import '../../data/database.dart';
import '../../data/lists_store.dart';
import '../../data/providers.dart';
import '../../data/subscription_store.dart';
import '../lists/entry_mark.dart';
import '../lists/entry_sheet.dart';
import '../lists/list_text.dart';
import '../reminders/reminder_service.dart';
import 'billing_cycle.dart';
import 'labels.dart';
import 'renewal.dart';
import 'subscription_item.dart';

/// Opens the form for a new subscription, or for editing [item].
Future<void> openSubscriptionForm(
  BuildContext context, {
  SubscriptionItem? item,
}) => Navigator.of(
  context,
).push(MaterialPageRoute<void>(builder: (_) => SubscriptionForm(item: item)));

class SubscriptionForm extends ConsumerStatefulWidget {
  const SubscriptionForm({super.key, this.item});

  final SubscriptionItem? item;

  @override
  ConsumerState<SubscriptionForm> createState() => _SubscriptionFormState();
}

class _SubscriptionFormState extends ConsumerState<SubscriptionForm> {
  late final Subscription? _old = widget.item?.data;
  late final AppSettings _settings = ref.read(settingsProvider).requireValue;

  late final _name = TextEditingController(text: _old?.name);
  late final _price = TextEditingController(
    text: _old?.price == null ? null : amountText(_old!.price!, _old.currency),
  );
  late final _rate = TextEditingController(text: _old?.rate?.toString());
  late final _notes = TextEditingController(text: _old?.notes);
  late final _count = TextEditingController(text: '${_old?.cycleCount ?? 28}');

  late var _cycle = _old?.cycle ?? BillingCycle.monthly;
  late var _isCustom = !presetCycles.containsKey(_cycle);
  late var _customUnit = presetCycles.containsKey(_old?.cycle)
      ? CycleUnit.day
      : _old?.cycle.unit ?? CycleUnit.day;
  late Day? _date = _old?.nextDate;
  late var _isTrial = _old?.status == SubscriptionStatus.trial;
  late var _autoRenew = _old?.autoRenew ?? true;
  late var _currency = _old?.currency ?? _settings.defaultCurrency;
  late int? _categoryId = _old?.categoryId;
  late int? _paymentMethodId = _old?.paymentMethodId;
  late final _flairIds = <int>{
    for (final flair in widget.item?.flairs ?? const <ListEntry>[]) flair.id!,
  };
  late Set<int> _reminders = _old == null
      ? _defaultReminders()
      : widget.item!.reminderDays.toSet();

  String? _nameError, _countError, _dateError, _priceError, _rateError;
  bool _changed = false;
  bool _remindersChanged = false;
  bool _saving = false;

  @override
  void dispose() {
    for (final field in [_name, _price, _rate, _notes, _count]) {
      field.dispose();
    }
    super.dispose();
  }

  void _change(VoidCallback change) => setState(() {
    change();
    _changed = true;
    if (_old == null && !_remindersChanged) _reminders = _defaultReminders();
  });

  Set<int> _defaultReminders() {
    final cycle = _typedCycle();
    return {
      if (_settings.remindOnDay) 0,
      if (_settings.remind3Days) 3,
      if (_settings.remind7Days &&
          cycle != null &&
          cycle.renewalsPerMonth <= 1 / 6)
        7,
      if (_isTrial && _settings.remindTrialEnd) 1,
    };
  }

  /// Reads the custom cycle fields. Null if the number is not usable.
  BillingCycle? _typedCycle() {
    if (!_isCustom) return _cycle;
    final count = int.tryParse(_count.text);
    final limit = _customUnit == CycleUnit.day ? 3650 : 120;
    return count == null || count < 1 || count > limit
        ? null
        : BillingCycle(_customUnit, count);
  }

  Future<void> _save() async {
    final cycle = _typedCycle();
    final date = _date;
    final priceText = _price.text.trim();
    final price = parseAmount(priceText, _currency);
    final isForeign = _currency != _settings.defaultCurrency;
    final rate = isForeign ? double.tryParse(_rate.text.trim()) : null;
    final rateMissing = rate == null || !rate.isFinite || rate <= 0;

    setState(() {
      _nameError = _name.text.trim().isEmpty ? 'Enter a name' : null;
      _countError = cycle == null ? 'Enter a number' : null;
      _dateError = date == null ? 'Pick a date' : null;
      _priceError = priceText.isNotEmpty && price == null
          ? 'Enter an amount like 199 or 199.50'
          : null;
      _rateError = isForeign && priceText.isNotEmpty && rateMissing
          ? 'Enter a rate'
          : null;
    });
    final hasError = [
      _nameError,
      _countError,
      _dateError,
      _priceError,
      _rateError,
    ].nonNulls.isNotEmpty;
    final messenger = ScaffoldMessenger.of(context);
    if (hasError) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Fix the fields marked in red')),
      );
      return;
    }

    setState(() => _saving = true);
    final navigator = Navigator.of(context);
    final store = ref.read(subscriptionStoreProvider);
    final reminders = ref.read(reminderServiceProvider);
    // The form is gone by the time the permission is answered.
    final container = ProviderScope.containerOf(context, listen: false);
    final today = ref.read(todayProvider);
    final draft = SubscriptionDraft(
      name: _name.text,
      cycle: cycle!,
      nextDate: date!,
      isTrial: _isTrial,
      autoRenew: _autoRenew,
      price: price,
      currency: _currency,
      rate: rateMissing ? null : rate,
      categoryId: _categoryId,
      paymentMethodId: _paymentMethodId,
      notes: _notes.text.trim(),
      flairIds: _flairIds,
      reminderDays: _reminders,
    );
    try {
      if (_old == null) {
        await store.add(draft, today: today);
      } else {
        await store.edit(_old.id, draft, today: today);
      }
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(content: Text('${draft.name.trim()} saved')),
      );
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save. Try again.')),
      );
      return;
    }
    if (_reminders.isEmpty) return;
    try {
      await reminders.askPermission();
      container.invalidate(remindersAllowedProvider);
    } catch (_) {
      // Home says so while notifications are off.
    }
  }

  Future<void> _pickDate() async {
    closeKeyboard();
    final today = ref.read(todayProvider);
    final picked = await pickDay(
      context,
      format: ref.read(dayFormatProvider),
      initial: _date ?? today,
      first: Day(2000, 1, 1),
      last: Day(today.year + 20, 12, 31),
    );
    if (picked != null && mounted) {
      _change(() {
        _date = picked;
        _dateError = null;
      });
    }
  }

  Future<void> _leave() async {
    final navigator = Navigator.of(context);
    if (await confirm(
      context,
      title: 'Discard your changes?',
      message: 'What you entered here is not saved.',
      yes: 'Discard',
      no: 'Keep editing',
      destructive: true,
    )) {
      navigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final muted = TextStyle(
      fontSize: 13,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
    final isLive = _old?.status.isLive ?? true;
    return PopScope(
      canPop: !_changed || _saving,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: const CloseButton(),
          title: Text(_old == null ? 'New subscription' : 'Edit subscription'),
          titleTextStyle: Theme.of(
            context,
          ).appBarTheme.titleTextStyle?.copyWith(fontSize: 20),
        ),
        bottomNavigationBar: SafeArea(
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: FilledButton(
              onPressed: _saving ? null : _save,
              child: const Text('Save'),
            ),
          ),
        ),
        body: ListView(
          // Built all at once, so no field loses its text while scrolling.
          cacheExtent: 5000,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              maxLength: 60,
              decoration: InputDecoration(
                labelText: 'Name',
                counterText: '',
                errorText: _nameError,
              ),
              onChanged: (_) => _change(() => _nameError = null),
            ),
            _section('Billing cycle', [
              ChoiceWrap(
                children: [
                  for (final MapEntry(key: cycle, value: label)
                      in presetCycles.entries)
                    ChoiceChip(
                      label: Text(label),
                      selected: !_isCustom && _cycle == cycle,
                      onSelected: (_) => _change(() {
                        _isCustom = false;
                        _cycle = cycle;
                      }),
                    ),
                  ChoiceChip(
                    label: const Text('Custom'),
                    selected: _isCustom,
                    onSelected: (_) => _change(() => _isCustom = true),
                  ),
                ],
              ),
              if (_isCustom) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 120,
                      child: TextField(
                        controller: _count,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: 'Every',
                          errorText: _countError,
                        ),
                        onChanged: (_) => _change(() => _countError = null),
                      ),
                    ),
                    SegmentedButton<CycleUnit>(
                      segments: const [
                        ButtonSegment(
                          value: CycleUnit.day,
                          label: Text('Days'),
                        ),
                        ButtonSegment(
                          value: CycleUnit.month,
                          label: Text('Months'),
                        ),
                      ],
                      selected: {_customUnit},
                      onSelectionChanged: (picked) =>
                          _change(() => _customUnit = picked.single),
                    ),
                  ],
                ),
              ],
            ]),
            _section('Renewal', [
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Autopay')),
                  ButtonSegment(value: false, label: Text('Manual')),
                ],
                selected: {_autoRenew},
                onSelectionChanged: (picked) =>
                    _change(() => _autoRenew = picked.single),
              ),
              const SizedBox(height: 6),
              Text(
                _autoRenew
                    ? 'The date moves on and a payment is logged for you.'
                    : 'The app asks if you renewed before it logs anything.',
                style: muted,
              ),
              if (isLive)
                SwitchListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                  title: const Text('On a trial now'),
                  value: _isTrial,
                  onChanged: (on) => _change(() => _isTrial = on),
                ),
            ]),
            const SizedBox(height: 16),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(4),
              child: InputDecorator(
                isEmpty: _date == null,
                decoration: InputDecoration(
                  labelText: _dateLabel(isLive),
                  errorText: _dateError,
                  suffixIcon: const Icon(Icons.calendar_today_outlined),
                ),
                child: _date == null
                    ? null
                    : Text(ref.watch(dayFormatProvider).format(_date!)),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: _price,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: _isTrial
                          ? 'Price after the trial'
                          : 'Price (optional)',
                      errorText: _priceError,
                      errorMaxLines: 2,
                    ),
                    onChanged: (_) => _change(() => _priceError = null),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 124,
                  child: DropdownButtonFormField<String>(
                    initialValue: _currency,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Currency'),
                    items: [
                      for (final code in {
                        _settings.defaultCurrency,
                        _currency,
                        ...currencies.keys,
                      })
                        DropdownMenuItem(value: code, child: Text(code)),
                    ],
                    onChanged: (value) => _change(() {
                      _currency = value!;
                      _rate.clear();
                      _rateError = null;
                    }),
                  ),
                ),
              ],
            ),
            if (_currency != _settings.defaultCurrency) ...[
              const SizedBox(height: 12),
              TextField(
                controller: _rate,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: '1 $_currency in ${_settings.defaultCurrency}',
                  errorText: _rateError,
                ),
                onChanged: (_) => _change(() => _rateError = null),
              ),
            ],
            _entrySection(
              ListKind.category,
              title: 'Category',
              isSelected: (id) => _categoryId == id,
              onTap: (id, on) => _categoryId = on ? id : null,
            ),
            _entrySection(
              ListKind.flair,
              isSelected: _flairIds.contains,
              onTap: (id, on) => on ? _flairIds.add(id) : _flairIds.remove(id),
            ),
            _entrySection(
              ListKind.paymentMethod,
              title: 'Paid via',
              isSelected: (id) => _paymentMethodId == id,
              onTap: (id, on) => _paymentMethodId = on ? id : null,
            ),
            _section('Remind me', [
              ChoiceWrap(
                children: [
                  for (final days in {
                    7,
                    3,
                    if (_isTrial) 1,
                    0,
                    ..._reminders,
                  }.toList()..sort((a, b) => b.compareTo(a)))
                    FilterChip(
                      label: Text(reminderLabel(days)),
                      selected: _reminders.contains(days),
                      onSelected: (on) => _change(() {
                        _remindersChanged = true;
                        on ? _reminders.add(days) : _reminders.remove(days);
                      }),
                    ),
                ],
              ),
            ]),
            const SizedBox(height: 20),
            TextField(
              controller: _notes,
              minLines: 2,
              maxLines: 6,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(labelText: 'Notes'),
              onChanged: (_) => _change(() {}),
            ),
          ],
        ),
      ),
    );
  }

  String _dateLabel(bool isLive) {
    if (!isLive) return 'Date';
    if (_isTrial) return 'Trial ends on';
    return _autoRenew ? 'Next renewal date' : 'Expiry date';
  }

  Widget _section(String title, List<Widget> children) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [SectionTitle(title), ...children],
    ),
  );

  /// Chips for one list, with a chip that adds a new entry and picks it.
  Widget _entrySection(
    ListKind kind, {
    String? title,
    required bool Function(int id) isSelected,
    required void Function(int id, bool on) onTap,
  }) {
    final entries = ref.watch(listEntriesProvider(kind)).value ?? const [];
    return _section(title ?? kind.title, [
      ChoiceWrap(
        children: [
          for (final entry in entries)
            if (isSelected(entry.id!) ||
                (!entry.archived && entry.inSubscriptions))
              FilterChip(
                avatar: kind == ListKind.flair
                    ? FlairDot(entry, radius: 5)
                    : null,
                showCheckmark: kind != ListKind.flair,
                label: Text(entry.name),
                selected: isSelected(entry.id!),
                onSelected: (on) => _change(() => onTap(entry.id!, on)),
              ),
          ActionChip(
            avatar: const Icon(Icons.add),
            label: Text('New ${kind.singular}'),
            onPressed: () async {
              closeKeyboard();
              final id = await showEntrySheet(context, kind);
              if (id != null && mounted) _change(() => onTap(id, true));
            },
          ),
        ],
      ),
    ]);
  }
}
