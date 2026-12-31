import 'package:drift/drift.dart' show Constant;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/day_format.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';
import 'package:manager/features/subscriptions/renewal.dart';
import 'package:manager/features/subscriptions/subscriptions_screen.dart';

import '../../test_app.dart';

void main() {
  late AppDatabase db;
  late SubscriptionStore store;
  final today = Day.today();

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> open(
    WidgetTester tester, {
    String? name,
    double text = 1,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Subscriptions'));
    await tester.pumpAndSettle();
    if (name != null) await tap(tester, find.text(name));
  }

  Future<int> add(
    String name, {
    int inDays = 10,
    int? price = 19900,
    bool autoRenew = true,
    BillingCycle cycle = BillingCycle.monthly,
    String currency = 'INR',
    double? rate,
    Set<int> flairs = const {},
  }) => store.add(
    SubscriptionDraft(
      name: name,
      cycle: cycle,
      nextDate: today.addDays(inDays),
      price: price,
      autoRenew: autoRenew,
      currency: currency,
      rate: rate,
      flairIds: flairs,
    ),
    today: today,
  );

  Future<Subscription> only() => db.select(db.subscriptions).getSingle();

  Finder field(String label) => find.widgetWithText(TextField, label);

  List<String> names(WidgetTester tester) => [
    for (final row in tester.widgetList<SubscriptionRow>(
      find.byType(SubscriptionRow),
    ))
      row.item.data.name,
  ];

  setUp(() {
    db = memoryDatabase();
    store = SubscriptionStore(db);
  });
  tearDown(() => db.close());

  testWidgets('adds a subscription, with a flair created on the way', (
    tester,
  ) async {
    await open(tester);
    await tap(tester, find.text('Add'));
    await tester.enterText(field('Name'), 'Netflix');
    await tap(tester, find.text('Quarterly'));
    await tap(tester, find.text('Next renewal date'));
    await tap(tester, find.text('OK'));
    expect(tester.testTextInput.isVisible, isFalse);
    await tester.enterText(field('Price (optional)'), '649.50');
    await tap(tester, find.text('Entertainment'));
    await tap(tester, find.text('New flair'));
    await tester.enterText(find.byType(TextField).last, 'Mine');
    await tap(tester, find.text('Save').last);
    await tap(tester, find.text('Save'));

    final saved = await only();
    expect(saved.name, 'Netflix');
    expect(saved.cycle, BillingCycle.quarterly);
    expect(saved.nextDate, today);
    expect(saved.price, 64950);
    expect(saved.categoryId, isNotNull);
    expect(await db.select(db.subscriptionFlairs).get(), hasLength(1));
    expect(find.text('₹649.50'), findsOneWidget);
    expect(find.text('Mine'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
  });

  testWidgets('marks what is missing and saves nothing', (tester) async {
    await open(tester);
    await tap(tester, find.text('Add'));
    await tester.enterText(field('Price (optional)'), '1.999');
    await tap(tester, find.text('Save'));
    expect(find.text('Enter a name'), findsOneWidget);
    expect(find.text('Pick a date'), findsOneWidget);
    expect(find.text('Enter an amount like 199 or 199.50'), findsOneWidget);
    expect(await db.select(db.subscriptions).get(), isEmpty);
  });

  testWidgets('a foreign price needs a rate', (tester) async {
    await open(tester);
    await tap(tester, find.text('Add'));
    await tester.enterText(field('Name'), 'Claude');
    await tap(tester, find.text('Next renewal date'));
    await tap(tester, find.text('OK'));
    await tester.enterText(field('Price (optional)'), '20');
    await tap(tester, find.text('INR'));
    await tap(tester, find.text('USD').last);
    await tap(tester, find.text('Save'));
    expect(find.text('Enter a rate'), findsOneWidget);

    await tester.enterText(field('1 USD in INR'), '85.5');
    await tap(tester, find.text('Save'));
    final saved = await only();
    expect((saved.price, saved.currency, saved.rate), (2000, 'USD', 85.5));
  });

  testWidgets('a custom cycle is saved', (tester) async {
    await open(tester);
    await tap(tester, find.text('Add'));
    await tester.enterText(field('Name'), 'Jio');
    await tap(tester, find.text('Custom'));
    await tester.enterText(field('Every'), '84');
    await tap(tester, find.text('Next renewal date'));
    await tap(tester, find.text('OK'));
    await tap(tester, find.text('Save'));
    expect((await only()).cycle, const BillingCycle(CycleUnit.day, 84));
    expect(find.text('Every 84 days'), findsOneWidget);
  });

  testWidgets('leaving a changed form asks first', (tester) async {
    await open(tester);
    await tap(tester, find.text('Add'));
    await tester.enterText(field('Name'), 'Half done');
    await tap(tester, find.byType(CloseButton));
    await tap(tester, find.text('Keep editing'));
    expect(find.text('Half done'), findsOneWidget);
    await tap(tester, find.byType(CloseButton));
    await tap(tester, find.text('Discard'));
    expect(find.text('New subscription'), findsNothing);
  });

  testWidgets('editing keeps the rest and records the new price', (
    tester,
  ) async {
    final flair = await db.select(db.flairs).get();
    final id = await add('Prime', flairs: {flair.first.id});
    await open(tester, name: 'Prime');
    await tap(tester, find.text('Edit'));
    await tester.enterText(field('Price (optional)'), '299');
    await tap(tester, find.text('Save'));

    final saved = await only();
    expect((saved.id, saved.price), (id, 29900));
    expect(saved.nextDate, today.addDays(10));
    expect(await db.select(db.subscriptionFlairs).get(), hasLength(1));
    expect(find.text('Price history'), findsOneWidget);
  });

  testWidgets('searches, sorts and filters', (tester) async {
    await add('Beta', inDays: 3, price: 10000);
    await add('Alpha', inDays: 9, price: 50000);
    await add(
      'Gamma',
      inDays: 1,
      price: 1000,
      currency: 'USD',
      rate: 85,
      cycle: BillingCycle.annual,
    );
    await store.pause(await add('Delta', inDays: 2, price: null));
    await open(tester);
    expect(names(tester), ['Gamma', 'Beta', 'Alpha', 'Delta']);

    await tap(tester, find.text('Sort: Next renewal'));
    await tap(tester, find.text('Price'));
    expect(names(tester), ['Gamma', 'Alpha', 'Beta', 'Delta']);

    await tester.enterText(find.byType(TextField), 'LPH');
    await tester.pumpAndSettle();
    expect(names(tester), ['Alpha']);
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();

    await tap(tester, find.text('Filter'));
    await tap(tester, find.widgetWithText(ChoiceChip, 'Annual'));
    await tap(tester, find.text('Show 1'));
    expect(names(tester), ['Gamma']);
    expect(find.text('Filters: 1'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    await tap(tester, find.text('Clear search and filters'));
    expect(names(tester), hasLength(4));
  });

  testWidgets('pauses, resumes and cancels', (tester) async {
    await add('Prime');
    await open(tester, name: 'Prime');
    await tap(tester, find.text('Pause'));
    await tap(tester, find.text('Pause').last);
    expect((await only()).status, SubscriptionStatus.paused);

    await tap(tester, find.text('Resume'));
    expect((await only()).status, SubscriptionStatus.active);

    await tap(tester, find.text('Mark cancelled'));
    await tap(tester, find.text('Mark cancelled').last);
    expect((await only()).status, SubscriptionStatus.cancelled);
    expect(find.text('You can use it until'), findsOneWidget);
  });

  testWidgets('skips a renewal without a payment, then deletes', (
    tester,
  ) async {
    await add('Prime', cycle: BillingCycle.weekly);
    await open(tester, name: 'Prime');
    await tap(tester, find.byIcon(Icons.more_vert));
    await tap(tester, find.text('Skip next renewal'));
    await tap(tester, find.text('Skip'));
    expect((await only()).nextDate, today.addDays(17));
    expect(await db.select(db.payments).get(), isEmpty);

    await tap(tester, find.byIcon(Icons.more_vert));
    await tap(tester, find.text('Delete'));
    await tap(tester, find.text('Delete').last);
    expect(await db.select(db.subscriptions).get(), isEmpty);
    expect(find.textContaining('No subscriptions yet.'), findsOneWidget);
  });

  testWidgets('a manual renewal is asked about, logged and corrected', (
    tester,
  ) async {
    await add('Gym', inDays: -2, autoRenew: false);
    await open(tester, name: 'Gym');
    await tap(tester, find.text('Yes'));
    expect(find.text('Did you renew it?'), findsNothing);
    expect((await db.select(db.payments).getSingle()).date, today.addDays(-2));

    await tap(
      tester,
      find.widgetWithText(
        ListTile,
        DayFormat.dayFirst.format(today.addDays(-2)),
      ),
    );
    await tester.enterText(field('Amount in INR'), '150');
    await tap(tester, find.text('Save'));
    expect((await db.select(db.payments).getSingle()).amount, 15000);

    await tap(tester, find.widgetWithText(ListTile, '₹150'));
    await tap(tester, find.text('Remove payment'));
    await tap(tester, find.text('Remove'));
    expect(await db.select(db.payments).get(), isEmpty);
  });

  testWidgets('answering no moves a manual one to expired', (tester) async {
    await add('Gym', inDays: -2, autoRenew: false);
    await open(tester, name: 'Gym');
    await tap(tester, find.text('No'));
    expect((await only()).status, SubscriptionStatus.expired);
  });

  testWidgets('logs passed renewals on opening and on coming back', (
    tester,
  ) async {
    final id = await add('Prime', cycle: BillingCycle.weekly);
    Future<void> setDate(int days) =>
        (db.update(db.subscriptions)..where((s) => s.id.equals(id))).write(
          SubscriptionsCompanion.custom(
            nextDate: Constant(today.addDays(days).toString()),
          ),
        );
    await setDate(-1);
    await open(tester);
    expect(await db.select(db.payments).get(), hasLength(1));
    expect((await only()).nextDate, today.addDays(6));

    await setDate(-3);
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
    expect(await db.select(db.payments).get(), hasLength(2));
  });

  testWidgets('changing the default currency asks for a rate', (tester) async {
    await add('Prime');
    await open(tester);
    await tap(tester, find.text('Settings'));
    await tap(tester, find.text('Default currency'));
    await tap(tester, find.text('US dollar (USD)'));
    await tester.enterText(find.byType(TextField), '80');
    await tap(tester, find.text('Change'));
    expect((await db.select(db.settings).getSingle()).defaultCurrency, 'USD');
    final saved = await only();
    expect((saved.price, saved.currency, saved.rate), (19900, 'INR', 1 / 80));
  });

  testWidgets('everything fits with large text and long names', (tester) async {
    final flairs = await db.select(db.flairs).get();
    const name = 'A very long subscription name that needs several lines';
    await add(
      name,
      price: 123456789,
      cycle: const BillingCycle(CycleUnit.day, 84),
      flairs: {for (final f in flairs) f.id},
    );
    await open(tester, text: 1.6);
    expect(tester.takeException(), isNull);
    await tap(tester, find.text('Filter'));
    expect(tester.takeException(), isNull);
    await tap(tester, find.text('Clear'));
    await tap(tester, find.text(name));
    expect(tester.takeException(), isNull);
    await tap(tester, find.text('Edit'));
    expect(tester.takeException(), isNull);
  });
}
