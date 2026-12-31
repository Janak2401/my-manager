import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/choice_wrap.dart';
import '../../core/section_title.dart';
import '../../core/theme.dart';
import '../../data/lists_store.dart';
import '../../data/providers.dart';
import '../backup/backup_screen.dart';
import '../lists/list_screen.dart';
import '../lists/list_text.dart';
import '../reminders/reminders_screen.dart';
import 'currency_setting.dart';
import 'date_format_setting.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme =
        ref.watch(settingsProvider).value?.appTheme ?? AppTheme.system;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          const SectionTitle('Your lists'),
          Card(
            child: Column(
              children: [
                for (final kind in ListKind.values) ...[
                  if (kind.index > 0) const Divider(height: 1),
                  ListTile(
                    title: Text(kind.title),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(builder: (_) => ListScreen(kind)),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('Money'),
          const Card(child: CurrencyTile()),
          const SizedBox(height: 24),
          const SectionTitle('Dates'),
          const Card(child: DateFormatTile()),
          const SizedBox(height: 24),
          const SectionTitle('Notifications'),
          Card(
            child: ListTile(
              title: const Text('Reminders'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const RemindersScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('Your data'),
          Card(
            child: ListTile(
              title: const Text('Backup and restore'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => openBackupScreen(context),
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('Theme'),
          ChoiceWrap(
            children: [
              for (final choice in AppTheme.values)
                ChoiceChip(
                  label: Text(choice.label),
                  selected: choice == theme,
                  onSelected: (_) =>
                      saveTheme(ref.read(databaseProvider), choice),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
