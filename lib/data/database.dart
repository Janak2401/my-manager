import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../core/day.dart';
import '../core/day_format.dart';
import '../features/subscriptions/billing_cycle.dart';
import '../features/subscriptions/renewal.dart';
import 'tables.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    Categories,
    Flairs,
    PaymentMethods,
    Subscriptions,
    SubscriptionFlairs,
    SubscriptionReminders,
    Payments,
    PriceChanges,
    Settings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'my_manager'));

  /// When this goes up, add the upgrade step and a test for it, and save the
  /// new schema with `dart run drift_dev schema dump`.
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _addStarterData();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.addColumn(settings, settings.dateFormat);
    },
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<void> _addStarterData() => batch((b) {
    b.insert(settings, const SettingsCompanion());
    b.insertAll(categories, [
      CategoriesCompanion.insert(
        name: 'Entertainment',
        color: 0xFF8A3A8F,
        icon: 'play',
      ),
      CategoriesCompanion.insert(
        name: 'AI & Tools',
        color: 0xFF2F5BD0,
        icon: 'spark',
      ),
      CategoriesCompanion.insert(
        name: 'Health',
        color: 0xFF0B7A75,
        icon: 'heart',
      ),
    ]);
    b.insertAll(flairs, [
      FlairsCompanion.insert(name: 'Must keep', color: 0xFF0B7A75),
      FlairsCompanion.insert(name: 'Consider cancelling', color: 0xFFB4481E),
      FlairsCompanion.insert(name: 'Shared with family', color: 0xFF2F5BD0),
    ]);
    b.insertAll(paymentMethods, [
      for (final name in ['GPay', 'Amazon Pay', 'Play Store', 'Cash'])
        PaymentMethodsCompanion.insert(name: name),
    ]);
  });
}

extension SubscriptionSchedule on Subscription {
  BillingCycle get cycle => BillingCycle(cycleUnit, cycleCount);

  Schedule get schedule => Schedule(
    status: status,
    autoRenew: autoRenew,
    nextDate: nextDate,
    cycle: cycle,
    billingDay: billingDay,
    resumeDate: resumeDate,
  );
}
