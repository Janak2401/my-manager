import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/data/backup_store.dart';
import 'package:manager/data/database.dart';
import 'package:manager/data/subscription_store.dart';
import 'package:manager/features/backup/backup_files.dart';
import 'package:manager/features/subscriptions/billing_cycle.dart';

import '../../test_app.dart';

class FakeFiles implements BackupFiles {
  /// Whether the phone's save or share screen is completed.
  bool completes = true;
  String? name;
  Uint8List? file;

  @override
  Future<bool> save(String name, Uint8List bytes) async {
    if (!completes) return false;
    this.name = name;
    file = bytes;
    return true;
  }

  @override
  Future<bool> share(String name, Uint8List bytes) => save(name, bytes);

  @override
  Future<Uint8List?> choose() async => file;
}

void main() {
  final today = Day(2026, 12, 10);
  late Directory folder;
  late AppDatabase db;
  late SubscriptionStore store;
  late BackupStore backups;
  late FakeFiles files;

  setUp(() {
    folder = Directory.systemTemp.createTempSync('my_manager_test');
    db = memoryDatabase();
    store = SubscriptionStore(db);
    backups = BackupStore(db, workFolder: folder, safeFolder: folder);
    files = FakeFiles();
  });
  tearDown(() async {
    await db.close();
    folder.deleteSync(recursive: true);
  });

  Future<void> add(String name) => store.add(
    SubscriptionDraft(
      name: name,
      cycle: BillingCycle.monthly,
      nextDate: Day(2026, 12, 20),
      price: 19900,
    ),
    today: today,
  );

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester, {double text = 1}) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(
      testApp(db, today: today, backups: backups, files: files),
    );
    await tester.pumpAndSettle();
    await tap(tester, find.text('Settings'));
    await tester.scrollUntilVisible(
      find.text('Backup and restore'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    await tap(tester, find.text('Backup and restore'));
  }

  Future<List<String>> names() async => [
    for (final s in await db.select(db.subscriptions).get()) s.name,
  ];

  test('names backups year first, and marks the ones from Dev', () {
    final day = Day(2026, 12, 31);
    expect(backupName(day, dev: false), 'my-mng-bkp 2026-12-31.db');
    expect(backupName(day, dev: true), 'my-mng-dev-bkp 2026-12-31.db');
  });

  testWidgets('saves, restores after asking, and undoes it', (tester) async {
    await add('Netflix');
    await open(tester);
    expect(find.text('Never'), findsOneWidget);
    await tap(tester, find.text('Save to a file'));
    expect(find.text('Never'), findsNothing);
    expect(files.name, 'my-mng-dev-bkp ${Day.today()}.db');

    await store.delete(1);
    await add('Prime');
    await add('Gym');
    await tester.pumpAndSettle();
    expect(find.text('Undo the last restore'), findsNothing);

    await tap(tester, find.text('Restore from a file'));
    expect(
      find.textContaining('1 subscription and 0 payments'),
      findsOneWidget,
    );
    expect(find.textContaining('including 2 subscriptions'), findsOneWidget);
    await tap(tester, find.text('Go back'));
    expect(await names(), ['Prime', 'Gym']);

    await tap(tester, find.text('Restore from a file'));
    await tap(tester, find.text('Replace my data'));
    expect(await names(), ['Netflix']);

    await tap(tester, find.text('Undo the last restore'));
    await tap(tester, find.text('Replace my data'));
    expect(await names(), ['Prime', 'Gym']);
  });

  testWidgets('a cancelled save does not count as a backup', (tester) async {
    files.completes = false;
    await open(tester);
    await tap(tester, find.text('Save to a file'));
    await tap(tester, find.text('Send to another app'));
    expect(find.text('Never'), findsOneWidget);
    await tap(tester, find.text('Restore from a file'));
    expect(find.text('Restore this backup?'), findsNothing);
  });

  testWidgets('a wrong file is explained and changes nothing', (tester) async {
    await add('Netflix');
    files.file = Uint8List.fromList('hello'.codeUnits);
    await open(tester);
    await tap(tester, find.text('Restore from a file'));
    expect(find.textContaining('not a My Manager backup'), findsOneWidget);
    expect(await names(), ['Netflix']);
  });

  testWidgets('renewals that passed since the backup are logged', (
    tester,
  ) async {
    await store.add(
      SubscriptionDraft(
        name: 'Netflix',
        cycle: BillingCycle.monthly,
        nextDate: Day(2026, 11, 20),
        price: 19900,
      ),
      today: Day(2026, 11, 1),
    );
    files.file = await backups.create(DateTime(2026, 11, 1));
    await store.delete(1);
    await open(tester);
    await tap(tester, find.text('Restore from a file'));
    await tap(tester, find.text('Replace my data'));
    expect((await db.select(db.payments).getSingle()).date, Day(2026, 11, 20));
  });

  testWidgets('fits with large text', (tester) async {
    await open(tester, text: 1.6);
    expect(tester.takeException(), isNull);
  });
}
