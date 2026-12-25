import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import 'reminder_plan.dart';

/// The phone's notifications.
abstract interface class ReminderService {
  /// Whether the phone lets this app show notifications.
  Future<bool> isAllowed();

  /// Asks if needed. Android stops asking after two refusals, so this can
  /// return false without anything having been shown.
  Future<bool> askPermission();

  /// Opens this app's notification settings on the phone.
  Future<void> openPhoneSettings();

  /// Makes [reminders] the only ones waiting.
  Future<void> replaceAll(List<Reminder> reminders);
}

final reminderServiceProvider = Provider<ReminderService>(
  (ref) => AndroidReminderService(),
);

/// Refreshed when the app comes back to the front.
final remindersAllowedProvider = FutureProvider<bool>(
  (ref) => ref.watch(reminderServiceProvider).isAllowed(),
);

class AndroidReminderService implements ReminderService {
  final _plugin = FlutterLocalNotificationsPlugin();

  late final Future<void> _ready = _plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('ic_reminder'),
    ),
  );

  AndroidFlutterLocalNotificationsPlugin get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()!;

  List<Reminder>? _latest;
  List<Reminder>? _scheduled;
  Future<void>? _working;

  @override
  Future<bool> isAllowed() async =>
      await _android.areNotificationsEnabled() ?? false;

  @override
  Future<bool> askPermission() async {
    await _ready;
    return await _android.requestNotificationsPermission() ?? false;
  }

  @override
  Future<void> openPhoneSettings() => _plugin.openAppNotificationSettings();

  /// Saving one subscription can call this several times in a row. Only one
  /// run happens at a time, and it ends with the latest list.
  @override
  Future<void> replaceAll(List<Reminder> reminders) {
    _latest = reminders;
    return _working ??= _work().whenComplete(() => _working = null);
  }

  Future<void> _work() async {
    await _ready;
    while (!listEquals(_latest, _scheduled)) {
      final reminders = _latest!;
      _scheduled = null;
      final changes = reminderChanges(
        reminders,
        waiting: {
          for (final request in await _plugin.pendingNotificationRequests())
            request.id,
        },
        now: DateTime.now(),
      );
      for (final id in changes.cancel) {
        await _plugin.cancel(id: id);
      }
      for (final reminder in changes.schedule) {
        await _plugin.zonedSchedule(
          id: reminder.id,
          title: reminder.title,
          body: reminder.body,
          // One exact moment, so the zone it is written in makes no difference.
          scheduledDate: tz.TZDateTime.from(reminder.at, tz.UTC),
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(
              'renewals',
              'Renewal reminders',
              channelDescription: 'Before a subscription renews or ends',
              importance: Importance.high,
              priority: Priority.high,
              category: AndroidNotificationCategory.reminder,
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        );
      }
      _scheduled = reminders;
    }
  }
}

/// Asks for permission, or opens the phone's settings if it can no longer ask.
Future<void> turnOnReminders(WidgetRef ref) async {
  final service = ref.read(reminderServiceProvider);
  if (!await service.askPermission()) await service.openPhoneSettings();
  ref.invalidate(remindersAllowedProvider);
}
