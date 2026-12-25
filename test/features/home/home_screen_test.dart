import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';
import 'package:manager/features/subscriptions/renewal.dart';

import '../../test_app.dart';

void main() {
  final today = Day(2026, 12, 10);
  late AppDatabase db;
  late SubscriptionStore store;

  Future<void> setLastBackup(DateTime? at) =>
      db.update(db.settings).write(SettingsCompanion(lastBackupAt: Value(at)));

  setUp(() async {
    db = memoryDatabase();
    store = SubscriptionStore(db);
    // Recent, so the nudge only shows in its own test.
    await setLastBackup(DateTime(2026, 12, 9));
  });
  tearDown(() => db.close());

  Future<int> add(
    String name,
    Day nextDate,
    int? price, {
    BillingCycle cycle = BillingCycle.monthly,
    bool autoRenew = true,
    String currency = 'INR',
    double? rate,
  }) => store.add(
    SubscriptionDraft(
      name: name,
      cycle: cycle,
      nextDate: nextDate,
      price: price,
      autoRenew: autoRenew,
      currency: currency,
      rate: rate,
      reminderDays: const {0, 3},
    ),
    today: today,
  );

  Future<void> open(WidgetTester tester, {double text = 1}) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(testApp(db, today: today));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('totals match a hand calculation', (tester) async {
    await add('Prime', Day(2026, 12, 20), 149900, cycle: BillingCycle.annual);
    await add('YouTube', Day(2026, 12, 15), 14900);
    await add('Claude', Day(2027, 1, 5), 2000, currency: 'USD', rate: 85);
    await add('Milk', Day(2026, 12, 12), 5000, cycle: BillingCycle.weekly);
    await add('Paper', Day(2026, 12, 5), 10000, autoRenew: false);
    await add(
      'Gym',
      Day(2026, 12, 1),
      null,
      cycle: BillingCycle.quarterly,
      autoRenew: false,
    );
    await store.pause(await add('Paused', Day(2026, 12, 18), 99900));
    await open(tester);

    // Prime 1499 + YouTube 149 + Milk 3 x 50 + Paper 100.
    expect(find.text('Left to pay in December'), findsOneWidget);
    expect(find.text('₹1,898'), findsOneWidget);
    expect(find.text('1 more with no price'), findsOneWidget);
    // 1499/12 + 149 + 20 x 85 + 50 x 365/84 + 100.
    expect(find.text('₹2,291.18'), findsOneWidget);

    // YouTube 149 + Claude 1700 + Milk 5 x 50 + Paper 100.
    await tap(tester, find.byTooltip('Next month'));
    expect(find.text('Due in January 2027'), findsOneWidget);
    expect(find.text('₹2,199'), findsOneWidget);
    await tap(tester, find.byTooltip('Previous month'));

    // Gym is asked about first, then Paper. Paying Paper moves its 100 over.
    expect(find.text('Did you renew Gym?'), findsOneWidget);
    await tap(tester, find.text('Yes').last);
    expect(find.text('₹1,798'), findsOneWidget);
    expect(
      find.text('₹100 already paid, 1 more with no price'),
      findsOneWidget,
    );
    expect(find.text('Did you renew Paper?'), findsNothing);
  });

  testWidgets('answering no expires it, and clears the section', (
    tester,
  ) async {
    await add('Gym', Day(2026, 12, 1), 50000, autoRenew: false);
    await open(tester);
    await tap(tester, find.text('No'));
    expect(
      (await db.select(db.subscriptions).getSingle()).status,
      SubscriptionStatus.expired,
    );
    expect(find.text('Needs attention'), findsNothing);
    expect(find.text('No renewals coming up.'), findsOneWidget);
    expect(find.text('Nothing due'), findsOneWidget);
  });

  testWidgets('a missing price can be added, keeping its reminders', (
    tester,
  ) async {
    await add('Netflix', Day(2026, 12, 20), null);
    await open(tester);
    await tap(tester, find.text('Add price'));
    await tester.enterText(
      find.widgetWithText(TextField, 'Price (optional)'),
      '199',
    );
    await tap(tester, find.text('Save'));
    expect(find.text('Needs attention'), findsNothing);
    expect(find.text('Left to pay in December'), findsOneWidget);
    expect(await db.select(db.subscriptionReminders).get(), hasLength(2));
  });

  testWidgets('shows the next four, and links to details and the list', (
    tester,
  ) async {
    for (var i = 5; i >= 1; i--) {
      await add('Item $i', today.addDays(i), 100);
    }
    await open(tester);
    expect(find.text('Item 4'), findsOneWidget);
    expect(find.text('Item 5'), findsNothing);
    expect(
      tester.getTopLeft(find.text('Item 1')).dy,
      lessThan(tester.getTopLeft(find.text('Item 2')).dy),
    );

    await tap(tester, find.text('Item 1'));
    expect(find.text('Next renewal'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tap(tester, find.text('See all'));
    expect(find.text('5 of 5'), findsOneWidget);
  });

  testWidgets('asks for a backup at first, and again after 30 days', (
    tester,
  ) async {
    await setLastBackup(null);
    await open(tester);
    expect(find.text('No backup yet'), findsNothing);

    await add('Netflix', Day(2026, 12, 20), 19900);
    await tester.pumpAndSettle();
    expect(find.text('No backup yet'), findsOneWidget);

    await setLastBackup(DateTime(2026, 11, 11, 23));
    await tester.pumpAndSettle();
    expect(find.text('Needs attention'), findsNothing);

    await setLastBackup(DateTime(2026, 11, 10, 1));
    await tester.pumpAndSettle();
    expect(find.text('Last backup was 30 days ago'), findsOneWidget);
  });

  testWidgets('everything fits with large text', (tester) async {
    const name = 'A very long subscription name that needs lines';
    await add(name, Day(2026, 12, 1), 1234567890, autoRenew: false);
    await add('$name two', Day(2026, 12, 20), 1234567890);
    await add('$name three', Day(2026, 12, 21), null);
    await open(tester, text: 1.6);
    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(ListView).first, const Offset(0, -900));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
