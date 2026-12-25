import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/lists_store.dart';
import '../../data/providers.dart';
import 'list_text.dart';

/// Where the subscriptions of a deleted entry go. Null means none.
typedef DeleteChoice = ({int? moveTo});

/// Asks before deleting [entry]. Returns null if the answer was no.
Future<DeleteChoice?> showDeleteDialog(
  BuildContext context,
  ListKind kind,
  ListEntry entry,
) => showDialog<DeleteChoice>(
  context: context,
  builder: (_) => _DeleteDialog(kind, entry),
);

class _DeleteDialog extends ConsumerStatefulWidget {
  const _DeleteDialog(this.kind, this.entry);

  final ListKind kind;
  final ListEntry entry;

  @override
  ConsumerState<_DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends ConsumerState<_DeleteDialog> {
  int? _moveTo;

  @override
  Widget build(BuildContext context) {
    final entry = widget.entry;
    final isFlair = widget.kind == ListKind.flair;
    final asksWhere = entry.usedBy > 0 && !isFlair;
    final others = [
      for (final other
          in ref.watch(listEntriesProvider(widget.kind)).value ??
              const <ListEntry>[])
        if (other.id != entry.id && !other.archived) other,
    ];
    final count = subscriptionCount(entry.usedBy);

    return AlertDialog(
      scrollable: true,
      title: Text('Delete ${entry.name}?'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            entry.usedBy == 0
                ? 'Nothing uses it.'
                : isFlair
                ? 'It comes off $count. Nothing else changes.'
                : 'Used by $count. Move to:',
          ),
          if (asksWhere)
            RadioGroup<int?>(
              groupValue: _moveTo,
              onChanged: (value) => setState(() => _moveTo = value),
              child: Column(
                children: [
                  for (final other in others)
                    RadioListTile<int?>(
                      contentPadding: EdgeInsets.zero,
                      value: other.id,
                      title: Text(other.name),
                    ),
                  RadioListTile<int?>(
                    contentPadding: EdgeInsets.zero,
                    value: null,
                    title: Text(widget.kind.noneLabel),
                  ),
                ],
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Keep it'),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => Navigator.pop(context, (moveTo: _moveTo)),
          child: const Text('Delete'),
        ),
      ],
    );
  }
}
