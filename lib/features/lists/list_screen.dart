import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/empty_message.dart';
import '../../core/looks.dart';
import '../../core/section_title.dart';
import '../../data/lists_store.dart';
import '../../data/providers.dart';
import 'entry_sheet.dart';
import 'list_text.dart';

/// Manages the categories, flairs or payment methods.
class ListScreen extends ConsumerWidget {
  const ListScreen(this.kind, {super.key});

  final ListKind kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loaded = ref.watch(listEntriesProvider(kind));
    return Scaffold(
      appBar: AppBar(title: Text(kind.title)),
      floatingActionButton: loaded.hasValue
          ? FloatingActionButton.extended(
              onPressed: () => showEntrySheet(context, kind),
              icon: const Icon(Icons.add),
              label: Text('Add ${kind.singular}'),
            )
          : null,
      body: switch (loaded) {
        AsyncValue(:final value?) => _Entries(kind, value),
        AsyncValue(hasError: true) => EmptyMessage(
          'Could not load your ${kind.title.toLowerCase()}.',
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Entries extends StatelessWidget {
  const _Entries(this.kind, this.entries);

  final ListKind kind;
  final List<ListEntry> entries;

  @override
  Widget build(BuildContext context) {
    final current = entries.where((e) => !e.archived).toList();
    final archived = entries.where((e) => e.archived).toList();
    return ListView(
      // The bottom space keeps the last row clear of the add button.
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 104),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
          child: Text(
            kind.help,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (current.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'No ${kind.title.toLowerCase()} yet.',
              textAlign: TextAlign.center,
            ),
          )
        else
          _EntryCard(kind, current),
        if (archived.isNotEmpty) ...[
          const SizedBox(height: 24),
          const SectionTitle('Archived'),
          _EntryCard(kind, archived),
        ],
      ],
    );
  }
}

class _EntryCard extends StatelessWidget {
  const _EntryCard(this.kind, this.entries);

  final ListKind kind;
  final List<ListEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          for (final (index, entry) in entries.indexed) ...[
            if (index > 0) const Divider(height: 1),
            ListTile(
              leading: _leading(context, entry),
              title: Text(entry.name),
              subtitle: Text(
                entry.usedBy == 0
                    ? 'Not used'
                    : 'Used by ${subscriptionCount(entry.usedBy)}',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showEntrySheet(context, kind, entry: entry),
            ),
          ],
        ],
      ),
    );
  }

  Widget? _leading(BuildContext context, ListEntry entry) {
    final color = entry.color;
    if (color == null) return null;
    final shown = displayColor(context, color);
    return switch (kind) {
      ListKind.category => Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(iconFor(entry.icon), color: shown, size: 22),
      ),
      _ => SizedBox(
        width: 24,
        child: Center(child: CircleAvatar(radius: 7, backgroundColor: shown)),
      ),
    };
  }
}
