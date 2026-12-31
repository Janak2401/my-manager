import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme.dart';
import 'data/providers.dart';
import 'features/home/home_screen.dart';
import 'features/reminders/reminder_plan.dart';
import 'features/reminders/reminder_service.dart';
import 'features/settings/settings_screen.dart';
import 'features/subscriptions/subscription_item.dart';
import 'features/subscriptions/subscriptions_screen.dart';

class ManagerApp extends ConsumerWidget {
  const ManagerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    // Wait for the saved theme, so the app never flashes in the wrong one.
    if (settings.isLoading && !settings.hasValue) return const SizedBox();
    final theme = settings.value?.appTheme ?? AppTheme.system;
    return MaterialApp(
      title: 'My Manager',
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark, black: theme == AppTheme.amoled),
      themeMode: theme.mode,
      home: const MainTabs(),
    );
  }
}

/// The bottom bar and the tab it shows. Later modules add a tab here.
class MainTabs extends ConsumerStatefulWidget {
  const MainTabs({super.key});

  @override
  ConsumerState<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends ConsumerState<MainTabs> {
  int _selected = 0;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        ref.read(todayProvider.notifier).refresh();
        _catchUp();
        ref.invalidate(remindersAllowedProvider);
        _planReminders();
      },
    );
    _catchUp();
    ref.listenManual(subscriptionItemsProvider, (_, _) => _planReminders());
    ref.listenManual(settingsProvider, (_, _) => _planReminders());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  /// Logs the renewals that passed since the app was last open.
  Future<void> _catchUp() async {
    try {
      await ref
          .read(subscriptionStoreProvider)
          .catchUp(ref.read(todayProvider));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update your renewals')),
      );
    }
  }

  /// Sets the phone's reminders to match the subscriptions and settings.
  Future<void> _planReminders() async {
    final items = ref.read(subscriptionItemsProvider).value;
    final settings = ref.read(settingsProvider).value;
    if (items == null || settings == null) return;
    try {
      await ref
          .read(reminderServiceProvider)
          .replaceAll(
            planReminders(
              items,
              minuteOfDay: settings.reminderMinute,
              dates: settings.dateFormat,
              now: DateTime.now(),
            ),
          );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not set your reminders')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selected,
        children: [
          HomeScreen(onSeeAll: () => setState(() => _selected = 1)),
          const SubscriptionsScreen(),
          const SettingsScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selected,
        onDestinationSelected: (index) => setState(() => _selected = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Subscriptions',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
