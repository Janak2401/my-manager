import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/day_format.dart';
import 'package:manager/core/theme.dart';
import 'package:manager/data/providers.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';

import 'test_app.dart';

void main() {
  testWidgets('opens on Home and switches between the three tabs', (
    tester,
  ) async {
    final database = memoryDatabase();
    addTearDown(database.close);
    await tester.pumpWidget(testApp(database));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Your totals and next renewals show here'),
      findsOneWidget,
    );

    await tester.tap(find.text('Subscriptions'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No subscriptions yet.'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Payment methods'), findsOneWidget);
  });

  testWidgets('the theme choice is applied and saved', (tester) async {
    final database = memoryDatabase();
    addTearDown(database.close);
    ThemeMode? mode() =>
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode;

    await tester.pumpWidget(testApp(database));
    await tester.pumpAndSettle();
    expect(mode(), ThemeMode.system);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).last, const Offset(0, -400));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(mode(), ThemeMode.dark);
    expect(
      (await database.select(database.settings).getSingle()).theme,
      'dark',
    );
  });

  testWidgets('Amoled is dark on pure black', (tester) async {
    final database = memoryDatabase();
    addTearDown(database.close);
    await saveTheme(database, AppTheme.amoled);
    await tester.pumpWidget(testApp(database));
    await tester.pumpAndSettle();
    final theme = Theme.of(tester.element(find.byType(Scaffold).first));
    expect(theme.brightness, Brightness.dark);
    expect(theme.scaffoldBackgroundColor, Colors.black);
    expect(theme.cardTheme.color, isNot(Colors.black));
  });

  testWidgets('the date format applies to text and to typing', (tester) async {
    final database = memoryDatabase();
    addTearDown(database.close);
    final reminders = FakeReminders();
    final today = Day.today();
    await SubscriptionStore(database).add(
      SubscriptionDraft(
        name: 'Netflix',
        cycle: BillingCycle.monthly,
        nextDate: today.addDays(5),
        reminderDays: const {0},
      ),
      today: today,
    );
    await tester.pumpWidget(testApp(database, reminders: reminders));
    await tester.pumpAndSettle();
    String body() => reminders.waiting.first.body;
    expect(body(), contains(DayFormat.dayFirst.format(today.addDays(5))));

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Date format'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('(yyyy-mm-dd)'));
    await tester.pumpAndSettle();
    expect(
      (await database.select(database.settings).getSingle()).dateFormat,
      DayFormat.yearFirst,
    );
    expect(body(), contains('${today.addDays(5)}'));

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Netflix').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Netflix').first);
    await tester.pumpAndSettle();
    expect(find.text('${today.addDays(5)}'), findsOneWidget);
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    final date = find.text('${today.addDays(5)}');
    await tester.ensureVisible(date);
    await tester.pumpAndSettle();
    await tester.tap(date);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    final field = find.descendant(
      of: find.byType(DatePickerDialog),
      matching: find.byType(TextField),
    );
    expect(
      tester.widget<TextField>(field).controller!.text,
      '${today.addDays(5)}',
    );
    await tester.enterText(field, '${today.addDays(9)}');
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('${today.addDays(9)}'), findsOneWidget);
  });
}
