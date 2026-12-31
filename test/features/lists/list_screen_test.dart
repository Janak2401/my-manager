import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/looks.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';

import '../../test_app.dart';

void main() {
  late AppDatabase db;

  /// Opens one of the lists from Settings, on a phone-sized screen.
  Future<void> open(WidgetTester tester, String list) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(testApp(db));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(list));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  setUp(() => db = memoryDatabase());
  tearDown(() => db.close());

  testWidgets('adds a category with a colour and icon', (tester) async {
    await open(tester, 'Categories');
    await tap(tester, find.text('Add category'));
    await tester.enterText(find.byType(TextField), 'Music');
    await tap(tester, find.bySemanticsLabel('Dark pink'));
    await tap(tester, find.bySemanticsLabel('Music').last);
    await tap(tester, find.text('Save'));

    expect(find.text('Music saved'), findsOneWidget);
    final saved = await (db.select(
      db.categories,
    )..where((c) => c.name.equals('Music'))).getSingle();
    expect(saved.color, 0xFFB0306A);
    expect(saved.icon, 'music');
  });

  testWidgets('colours sit six per row and are easy to tap', (tester) async {
    Finder color(String name) => find.bySemanticsLabel(name);
    await open(tester, 'Categories');
    await tap(tester, find.text('Add category'));
    for (final (width, perRow) in [(360.0, 6), (411.0, 6), (800.0, 6)]) {
      tester.view.physicalSize = Size(width, 844);
      await tester.pumpAndSettle();
      final top = tester.getTopLeft(color('Dark red')).dy;
      final names = [for (final c in pickableColors) 'Dark ${c.name}'];
      expect(
        names.where((n) => tester.getTopLeft(color(n)).dy == top),
        hasLength(perRow),
        reason: '$width wide',
      );
    }
    // The layout still holds where six do not fit.
    tester.view.physicalSize = const Size(320, 844);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final square = tester.getRect(color('Dark pink'));
    expect(square.size, const Size(48, 48));
    await tester.ensureVisible(color('Dark pink'));
    await tester.pumpAndSettle();
    await tester.tapAt(
      tester.getTopLeft(color('Dark pink')) + const Offset(1, 24),
    );
    await tester.pumpAndSettle();
    expect(
      find.descendant(
        of: color('Dark pink'),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );
  });

  testWidgets('marks icons other categories use, but allows them', (
    tester,
  ) async {
    await open(tester, 'Categories');
    await tap(tester, find.text('Add category'));
    await tester.enterText(find.byType(TextField), 'Doctor');
    await tap(tester, find.bySemanticsLabel('Heart, used by Health'));
    await tap(tester, find.text('Save'));
    expect(find.text('Doctor saved'), findsOneWidget);
  });

  testWidgets('needs a name, and one that is not taken', (tester) async {
    await open(tester, 'Flairs');
    await tap(tester, find.text('Add flair'));
    await tap(tester, find.text('Save'));
    expect(find.text('Enter a name'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'must keep');
    await tap(tester, find.text('Save'));
    expect(find.text('You already have "Must keep"'), findsOneWidget);
    expect(find.text('Icon'), findsNothing);
  });

  testWidgets('archives and restores', (tester) async {
    await open(tester, 'Payment methods');
    await tap(tester, find.text('Cash'));
    await tap(tester, find.text('Archive'));
    expect(find.text('Archived'), findsOneWidget);
    await tap(tester, find.text('Cash'));
    await tap(tester, find.text('Restore'));
    expect(find.text('Archived'), findsNothing);
  });

  testWidgets('deleting a used category asks where to move it', (tester) async {
    await SubscriptionStore(db).add(
      SubscriptionDraft(
        name: 'Netflix',
        cycle: BillingCycle.monthly,
        nextDate: Day(2027, 1, 20),
        categoryId: 1,
      ),
      today: Day(2026, 12, 25),
    );
    await open(tester, 'Categories');
    expect(find.text('Used by 1 subscription'), findsOneWidget);
    await tap(tester, find.text('Entertainment'));
    await tap(tester, find.text('Delete'));
    expect(find.text('Used by 1 subscription. Move to:'), findsOneWidget);
    await tap(tester, find.widgetWithText(RadioListTile<int?>, 'AI & Tools'));
    await tap(tester, find.text('Delete').last);

    expect(find.text('Entertainment deleted'), findsOneWidget);
    expect((await db.select(db.subscriptions).getSingle()).categoryId, 2);
  });

  testWidgets('"Keep it" deletes nothing', (tester) async {
    await open(tester, 'Flairs');
    await tap(tester, find.text('Must keep'));
    await tap(tester, find.text('Delete'));
    await tap(tester, find.text('Keep it'));
    expect(await db.select(db.flairs).get(), hasLength(3));
  });
}
