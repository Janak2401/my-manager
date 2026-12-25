import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
