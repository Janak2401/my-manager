import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/looks.dart';
import '../../core/section_title.dart';
import '../../data/lists_store.dart';
import '../../data/providers.dart';
import 'delete_dialog.dart';
import 'list_text.dart';

/// Opens the form for a new entry, or for editing [entry]. Returns the id if
/// it was saved.
Future<int?> showEntrySheet(
  BuildContext context,
  ListKind kind, {
  ListEntry? entry,
}) => showModalBottomSheet<int>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => EntrySheet(kind, entry: entry),
);

class EntrySheet extends ConsumerStatefulWidget {
  const EntrySheet(this.kind, {super.key, this.entry});

  final ListKind kind;
  final ListEntry? entry;

  @override
  ConsumerState<EntrySheet> createState() => _EntrySheetState();
}

class _EntrySheetState extends ConsumerState<EntrySheet> {
  late final _name = TextEditingController(text: widget.entry?.name);
  late int _color = widget.entry?.color ?? defaultColor;
  late String _icon = widget.entry?.icon ?? 'tag';
  late bool _inSubscriptions = widget.entry?.inSubscriptions ?? true;
  late bool _inExpenses = widget.entry?.inExpenses ?? true;
  late bool _inBudget = widget.entry?.inBudget ?? true;
  String? _nameError;
  bool _busy = false;

  ListKind get _kind => widget.kind;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  /// Runs [action], then closes the sheet and shows [message].
  Future<void> _finish(Future<int?> Function() action, String message) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      final id = await action();
      navigator.pop(id);
      messenger.showSnackBar(SnackBar(content: Text(message)));
    } on DuplicateNameException catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _nameError = 'You already have "${error.name}"';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _nameError = 'Could not save. Try again.';
      });
    }
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'Enter a name');
      return;
    }
    final isCategory = _kind == ListKind.category;
    _finish(
      () => ref
          .read(listsStoreProvider)
          .save(
            _kind,
            ListEntry(
              id: widget.entry?.id,
              name: name,
              color: _kind == ListKind.paymentMethod ? null : _color,
              icon: isCategory ? _icon : null,
              inSubscriptions: _inSubscriptions,
              inExpenses: _inExpenses,
              inBudget: _inBudget,
              archived: widget.entry?.archived ?? false,
            ),
          ),
      '$name saved',
    );
  }

  void _toggleArchived(ListEntry entry) => _finish(() async {
    await ref
        .read(listsStoreProvider)
        .setArchived(_kind, entry.id!, !entry.archived);
    return null;
  }, entry.archived ? '${entry.name} restored' : '${entry.name} archived');

  Future<void> _delete(ListEntry entry) async {
    final choice = await showDeleteDialog(context, _kind, entry);
    if (choice == null || !mounted) return;
    await _finish(() async {
      await ref
          .read(listsStoreProvider)
          .delete(_kind, entry.id!, moveTo: choice.moveTo);
      return null;
    }, '${entry.name} deleted');
  }

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${entry == null ? 'New' : 'Edit'} ${_kind.singular}',
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            autofocus: entry == null,
            maxLength: 30,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: 'Name',
              errorText: _nameError,
              counterText: '',
            ),
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
            onSubmitted: (_) => _save(),
          ),
          if (_kind != ListKind.paymentMethod) ...[
            const SizedBox(height: 20),
            const SectionTitle('Colour'),
            _colors(),
          ],
          if (_kind == ListKind.category) ...[
            const SizedBox(height: 20),
            const SectionTitle('Icon'),
            _icons(),
            const SizedBox(height: 20),
            const SectionTitle('Show in'),
            _modules(),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: const Text('Save'),
          ),
          if (entry != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: _busy ? null : () => _toggleArchived(entry),
                    child: Text(entry.archived ? 'Restore' : 'Archive'),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error,
                    ),
                    onPressed: _busy ? null : () => _delete(entry),
                    child: const Text('Delete'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _colors() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _shades('Dark', [
        for (final c in pickableColors) (c.dark, 'Dark ${c.name}'),
      ]),
      const SizedBox(height: 12),
      _shades('Light', [
        for (final c in pickableColors) (c.light, 'Light ${c.name}'),
      ]),
    ],
  );

  Widget _shades(String title, List<(int, String)> colors) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: TextStyle(
          fontSize: 13,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: 6),
      _ChoiceGrid(
        children: [
          for (final (color, name) in colors)
            _Choice(
              label: name,
              selected: _color == color,
              background: Color(color),
              onTap: () => setState(() => _color = color),
              child: _color == color
                  ? Icon(Icons.check, color: markOn(Color(color)))
                  : null,
            ),
        ],
      ),
    ],
  );

  Widget _icons() {
    final scheme = Theme.of(context).colorScheme;
    final entries =
        ref.watch(listEntriesProvider(ListKind.category)).value ?? const [];
    final users = <String, String>{
      for (final other in entries)
        if (other.id != widget.entry?.id && !other.archived)
          other.icon!: other.name,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ChoiceGrid(
          children: [
            for (final MapEntry(:key, value: (icon, name))
                in pickableIcons.entries)
              _Choice(
                label: users.containsKey(key)
                    ? '$name, used by ${users[key]}'
                    : name,
                selected: _icon == key,
                background: _icon == key
                    ? scheme.primary
                    : scheme.surfaceContainerHighest,
                onTap: () => setState(() => _icon = key),
                child: Badge(
                  isLabelVisible: users.containsKey(key),
                  smallSize: 8,
                  backgroundColor: scheme.tertiary,
                  child: Icon(
                    icon,
                    color: _icon == key
                        ? scheme.onPrimary
                        : scheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
        if (users.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'A dot means another category uses it. You can still pick it.',
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
            ),
          ),
      ],
    );
  }

  Widget _modules() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Wrap(
        spacing: 8,
        children: [
          FilterChip(
            label: const Text('Subscriptions'),
            selected: _inSubscriptions,
            onSelected: (on) => setState(() => _inSubscriptions = on),
          ),
          FilterChip(
            label: const Text('Expenses'),
            selected: _inExpenses,
            onSelected: (on) => setState(() => _inExpenses = on),
          ),
          FilterChip(
            label: const Text('Budget'),
            selected: _inBudget,
            onSelected: (on) => setState(() => _inBudget = on),
          ),
        ],
      ),
      Text(
        'Expenses and Budget apply once those screens are added.',
        style: TextStyle(
          fontSize: 13,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ],
  );
}

/// Six choices per row across the full width, or fewer if they do not fit.
class _ChoiceGrid extends StatelessWidget {
  const _ChoiceGrid({required this.children});

  static const _perRow = 6;

  /// Keeps the choices together on a wide screen.
  static const _maxGap = 16.0;

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final perRow = min(_perRow, width ~/ _Choice.tapSize);
      final gap = min(
        _maxGap,
        ((width - perRow * _Choice.tapSize) / (perRow - 1)).floorToDouble(),
      );
      return SizedBox(
        width: perRow * _Choice.tapSize + (perRow - 1) * gap,
        child: Wrap(spacing: gap, runSpacing: 8, children: children),
      );
    },
  );
}

/// A square that can be picked. The space right around it can be tapped too.
class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.background,
    required this.onTap,
    this.child,
  });

  final String label;
  final bool selected;
  final Color background;
  final VoidCallback onTap;
  static const tapSize = 48.0;
  static const _size = 44.0;

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all((tapSize - _size) / 2),
          child: Material(
            color: background,
            borderRadius: BorderRadius.circular(12),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: SizedBox.square(
                dimension: _size,
                child: Center(child: child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
