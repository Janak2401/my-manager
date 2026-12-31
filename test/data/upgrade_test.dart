import 'dart:io';

import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/day_format.dart';
import 'package:manager/data/backup_store.dart';
import 'package:manager/data/database.dart';

import 'generated_schema/schema.dart';

/// Rows as version 1 wrote them.
const _version1Rows = [
  "INSERT INTO settings (default_currency, theme, reminder_minute) "
      "VALUES ('USD', 'dark', 600)",
  "INSERT INTO categories (name, color, icon) "
      "VALUES ('Health', ${0xFF0B7A75}, 'heart')",
  "INSERT INTO subscriptions (name, status, cycle_unit, cycle_count, "
      "next_date, billing_day, auto_renew, price, currency, category_id) "
      "VALUES ('Gym', 'active', 'month', 1, '2027-01-31', 31, 1, 99900, "
      "'INR', 1)",
  "INSERT INTO payments (subscription_id, date, amount, currency) "
      "VALUES (1, '2026-12-31', 99900, 'INR')",
];

Future<void> _expectUpgraded(AppDatabase db) async {
  final settings = await db.select(db.settings).getSingle();
  expect(settings.dateFormat, DayFormat.dayFirst);
  expect(
    (settings.defaultCurrency, settings.theme, settings.reminderMinute),
    ('USD', 'dark', 600),
  );
  final subscription = await db.select(db.subscriptions).getSingle();
  expect(
    (subscription.name, subscription.nextDate, subscription.categoryId),
    ('Gym', Day(2027, 1, 31), 1),
  );
  expect((await db.select(db.categories).getSingle()).color, 0xFF0B7A75);
  expect((await db.select(db.payments).getSingle()).amount, 99900);
}

void main() {
  final verifier = SchemaVerifier(GeneratedHelper());

  test('version 1 upgrades to version 2 and keeps its data', () async {
    final schema = await verifier.schemaAt(1);
    _version1Rows.forEach(schema.rawDatabase.execute);
    final db = AppDatabase(schema.newConnection());
    addTearDown(db.close);
    await verifier.migrateAndValidate(db, 2);
    await _expectUpgraded(db);
  });

  test('a version 1 backup can be restored', () async {
    final folder = Directory.systemTemp.createTempSync('my_manager_test');
    addTearDown(() => folder.deleteSync(recursive: true));
    final schema = await verifier.schemaAt(1);
    _version1Rows.forEach(schema.rawDatabase.execute);
    final file = File('${folder.path}/version1.db');
    schema.rawDatabase
      ..execute('PRAGMA application_id = ${0x4D794D67}')
      ..execute('VACUUM INTO ?', [file.path]);

    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final backups = BackupStore(db, workFolder: folder, safeFolder: folder);
    await backups.restore(await backups.read(file.readAsBytesSync()));
    await _expectUpgraded(db);
  });
}
