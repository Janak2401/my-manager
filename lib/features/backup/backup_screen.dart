import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/confirm.dart';
import '../../core/day.dart';
import '../../data/backup_store.dart';
import '../../data/providers.dart';
import '../subscriptions/subscription_item.dart';
import 'backup_files.dart';

Future<void> openBackupScreen(BuildContext context) => Navigator.of(
  context,
).push(MaterialPageRoute<void>(builder: (_) => const BackupScreen()));

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool _busy = false;

  /// Runs one action at a time and reports how it went.
  Future<void> _run(Future<String?> Function(BackupStore store) action) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    String? message;
    try {
      message = await action(await ref.read(backupStoreProvider.future));
    } on BackupException catch (error) {
      message = switch (error.problem) {
        BackupProblem.notABackup =>
          'That file is not a My Manager backup, or it is damaged. '
              'Nothing was changed.',
        BackupProblem.newerVersion =>
          'That backup is from a newer version of My Manager. Update the app '
              'first. Nothing was changed.',
      };
    } catch (_) {
      message = 'That did not work. Your data is unchanged.';
    }
    if (mounted) setState(() => _busy = false);
    if (message != null) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _backUp(
    Future<bool> Function(String name, Uint8List bytes) store,
    String done,
  ) => _run((backups) async {
    final now = DateTime.now();
    final bytes = await backups.create(now);
    if (!await store(backupName(Day.of(now)), bytes)) return null;
    await backups.markSaved(now);
    return done;
  });

  Future<void> _restoreFile() => _run((backups) async {
    final bytes = await ref.read(backupFilesProvider).choose();
    if (bytes == null) return null;
    return _confirmAndRestore(
      backups,
      await backups.read(bytes),
      title: 'Restore this backup?',
    );
  });

  Future<void> _undo() => _run(
    (backups) async => _confirmAndRestore(
      backups,
      await backups.readBeforeRestore(),
      title: 'Go back to the earlier data?',
    ),
  );

  Future<String?> _confirmAndRestore(
    BackupStore backups,
    Backup backup, {
    required String title,
  }) async {
    final current = ref.read(subscriptionItemsProvider).value?.length ?? 0;
    final dates = ref.read(dayFormatProvider);
    final savedAt = backup.savedAt;
    final from = savedAt == null
        ? 'It has'
        : 'Backed up on ${dates.format(Day.of(savedAt))}, with';
    if (!mounted) return null;
    final yes = await confirm(
      context,
      title: title,
      message:
          '$from ${_count(backup.subscriptions, 'subscription')} and '
          '${_count(backup.payments, 'payment')}. It replaces everything in '
          'the app now, including ${_count(current, 'subscription')}. You can '
          'undo this afterwards.',
      yes: 'Replace my data',
      destructive: true,
    );
    if (!yes) return null;
    await backups.restore(backup);
    // Renewals may have passed since it was made. If this fails, it happens
    // the next time the app opens.
    try {
      await ref
          .read(subscriptionStoreProvider)
          .catchUp(ref.read(todayProvider));
    } catch (_) {}
    return 'Restored ${_count(backup.subscriptions, 'subscription')}';
  }

  String _count(int count, String what) =>
      '$count $what${count == 1 ? '' : 's'}';

  @override
  Widget build(BuildContext context) {
    final lastBackup = ref.watch(settingsProvider).value?.lastBackupAt;
    final dates = ref.watch(dayFormatProvider);
    final canUndo =
        ref.watch(backupStoreProvider).value?.canUndoRestore ?? false;
    final files = ref.read(backupFilesProvider);
    final muted = TextStyle(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Backup and restore')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Last backup', style: muted),
                  Text(
                    lastBackup == null
                        ? 'Never'
                        : dates.format(Day.of(lastBackup)),
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _busy ? null : () => _backUp(files.save, 'Backup saved'),
            child: const Text('Save to a file'),
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: _busy
                ? null
                : () => _backUp(files.share, 'Backup shared'),
            child: const Text('Send to another app'),
          ),
          const SizedBox(height: 12),
          Text(
            'Keep a copy somewhere other than this phone. The file is not '
            'locked, so anyone who has it can read your subscriptions.',
            style: muted,
          ),
          const SizedBox(height: 28),
          Card(
            child: Column(
              children: [
                ListTile(
                  title: const Text('Restore from a file'),
                  subtitle: const Text('You see what is in it first'),
                  trailing: const Icon(Icons.chevron_right),
                  enabled: !_busy,
                  onTap: _restoreFile,
                ),
                if (canUndo) ...[
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Undo the last restore'),
                    subtitle: const Text('Go back to the data from before it'),
                    trailing: const Icon(Icons.chevron_right),
                    enabled: !_busy,
                    onTap: _undo,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
