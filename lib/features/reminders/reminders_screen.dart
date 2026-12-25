import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/section_title.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'reminder_service.dart';

class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).requireValue;
    final allowed = ref.watch(remindersAllowedProvider).value ?? true;
    final time = TimeOfDay(
      hour: settings.reminderMinute ~/ 60,
      minute: settings.reminderMinute % 60,
    );
    final muted = TextStyle(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );

    Future<void> save(SettingsCompanion change) async {
      final messenger = ScaffoldMessenger.of(context);
      final db = ref.read(databaseProvider);
      try {
        await db.update(db.settings).write(change);
      } catch (_) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Could not save. Try again.')),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (!allowed) ...[
            Card(
              child: ListTile(
                title: const Text('Notifications are off'),
                subtitle: const Text('Reminders cannot reach you'),
                trailing: FilledButton.tonal(
                  onPressed: () => turnOnReminders(ref),
                  child: const Text('Turn on'),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
          Card(
            child: ListTile(
              title: const Text('Time'),
              subtitle: const Text('For all reminders'),
              trailing: Text(
                time.format(context),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: time,
                );
                if (picked == null) return;
                await save(
                  SettingsCompanion(
                    reminderMinute: Value(picked.hour * 60 + picked.minute),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('For new subscriptions'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('7 days before'),
                  subtitle: const Text('Semi-annual, annual or longer'),
                  value: settings.remind7Days,
                  onChanged: (on) =>
                      save(SettingsCompanion(remind7Days: Value(on))),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('3 days before'),
                  value: settings.remind3Days,
                  onChanged: (on) =>
                      save(SettingsCompanion(remind3Days: Value(on))),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('On the day'),
                  value: settings.remindOnDay,
                  onChanged: (on) =>
                      save(SettingsCompanion(remindOnDay: Value(on))),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('1 day before a trial ends'),
                  value: settings.remindTrialEnd,
                  onChanged: (on) =>
                      save(SettingsCompanion(remindTrialEnd: Value(on))),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              'Subscriptions you already have keep their own choices. Edit one '
              'to change them.',
              style: muted,
            ),
          ),
        ],
      ),
    );
  }
}
