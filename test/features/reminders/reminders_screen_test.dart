import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';

import '../../test_app.dart';

void main() {
  late AppDatabase db;
  late SubscriptionStore store;
  final today = Day.today();

  setUp(() {
    db = memoryDatabase();
    store = SubscriptionStore(db);
  });
  tearDown(() => db.close());

  Future<void> add() => store.add(
    SubscriptionDraft(
      name: 'Netflix',
      cycle: BillingCycle.monthly,
      nextDate: today.addDays(10),
      reminderDays: const {0},
      price: 19900,
    ),
    today: today,
  );

  Future<void> open(WidgetTester tester, FakeReminders reminders) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(testApp(db, reminders: reminders));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('follows every change to a subscription', (tester) async {
    final phone = FakeReminders();
    await open(tester, phone);
    expect(phone.waiting, isEmpty);

    await add();
    await tester.pumpAndSettle();
    expect(Day.of(phone.waiting.first.at), today.addDays(10));

    final id = (await db.select(db.subscriptions).getSingle()).id;
    await store.pause(id);
    await tester.pumpAndSettle();
    expect(phone.waiting, isEmpty);
  });

  testWidgets('a new time moves the reminders', (tester) async {
    final phone = FakeReminders();
    await add();
    await open(tester, phone);
    expect(phone.waiting.first.at.hour, 9);
    await db
        .update(db.settings)
        .write(const SettingsCompanion(reminderMinute: Value(18 * 60 + 30)));
    await tester.pumpAndSettle();
    final at = phone.waiting.first.at;
    expect((at.hour, at.minute), (18, 30));
  });

  testWidgets('defaults apply to the next new subscription', (tester) async {
    final phone = FakeReminders(allowed: false);
    await open(tester, phone);
    await tap(tester, find.text('Settings'));
    await tap(tester, find.text('Reminders'));
    await tap(tester, find.text('3 days before'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tap(tester, find.text('Subscriptions'));
    await tap(tester, find.text('Add').hitTestable());
    await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Prime');
    await tap(tester, find.text('On a trial now'));
    await tap(tester, find.text('Trial ends on'));
    await tap(tester, find.text('OK'));
    await tap(tester, find.text('Save'));

    final days = [
      for (final r in await db.select(db.subscriptionReminders).get())
        r.daysBefore,
    ];
    expect(days, unorderedEquals([0, 1]));
    expect(phone.asked, 1);
  });

  testWidgets('says when notifications are off, until turned on', (
    tester,
  ) async {
    await add();
    await open(tester, FakeReminders(allowed: false));
    expect(find.text('Notifications are off'), findsOneWidget);
    await tap(tester, find.text('Turn on'));
    expect(find.text('Notifications are off'), findsNothing);
  });

  testWidgets('opens phone settings once Android stops asking', (tester) async {
    final phone = FakeReminders(allowed: false, grants: false);
    await add();
    await open(tester, phone);
    await tap(tester, find.text('Turn on'));
    expect(phone.openedSettings, 1);
    expect(find.text('Notifications are off'), findsOneWidget);
  });
}
