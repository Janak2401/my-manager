import 'package:drift/drift.dart';

import '../core/day.dart';
import '../core/day_format.dart';
import '../features/subscriptions/billing_cycle.dart';
import '../features/subscriptions/renewal.dart';

class DayConverter extends TypeConverter<Day, String> {
  const DayConverter();

  @override
  Day fromSql(String fromDb) => Day.parse(fromDb);

  @override
  String toSql(Day value) => value.toString();
}

// Categories, flairs and payment methods belong to no module, so expenses and
// budgets can use them later.

@DataClassName('ItemCategory')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get color => integer()();
  TextColumn get icon => text()();
  BoolColumn get inSubscriptions =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get inExpenses => boolean().withDefault(const Constant(true))();
  BoolColumn get inBudget => boolean().withDefault(const Constant(true))();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
}

@DataClassName('Flair')
class Flairs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get color => integer()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
}

@DataClassName('PaymentMethod')
class PaymentMethods extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();
}

@DataClassName('Subscription')
class Subscriptions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get status => textEnum<SubscriptionStatus>()();
  TextColumn get cycleUnit => textEnum<CycleUnit>()();
  IntColumn get cycleCount => integer()();
  TextColumn get nextDate => text().map(const DayConverter())();
  IntColumn get billingDay => integer()();
  TextColumn get resumeDate => text().map(const DayConverter()).nullable()();
  BoolColumn get autoRenew => boolean()();

  /// In minor units. Null when the price is not known yet.
  IntColumn get price => integer().nullable()();
  TextColumn get currency => text().withLength(min: 3, max: 3)();

  /// Default currency per unit of [currency]. Null when they are the same.
  RealColumn get rate => real().nullable()();
  IntColumn get categoryId => integer().nullable().references(
    Categories,
    #id,
    onDelete: KeyAction.setNull,
  )();
  IntColumn get paymentMethodId => integer().nullable().references(
    PaymentMethods,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

@DataClassName('SubscriptionFlair')
class SubscriptionFlairs extends Table {
  IntColumn get subscriptionId =>
      integer().references(Subscriptions, #id, onDelete: KeyAction.cascade)();
  IntColumn get flairId =>
      integer().references(Flairs, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {subscriptionId, flairId};
}

@DataClassName('SubscriptionReminder')
class SubscriptionReminders extends Table {
  IntColumn get subscriptionId =>
      integer().references(Subscriptions, #id, onDelete: KeyAction.cascade)();
  IntColumn get daysBefore => integer()();

  @override
  Set<Column> get primaryKey => {subscriptionId, daysBefore};
}

@DataClassName('Payment')
class Payments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get subscriptionId =>
      integer().references(Subscriptions, #id, onDelete: KeyAction.cascade)();
  TextColumn get date => text().map(const DayConverter())();
  IntColumn get amount => integer().nullable()();
  TextColumn get currency => text().withLength(min: 3, max: 3)();

  /// The rate when it was paid, so later rate changes don't alter history.
  RealColumn get rate => real().nullable()();
}

@DataClassName('PriceChange')
class PriceChanges extends Table {
  IntColumn get subscriptionId =>
      integer().references(Subscriptions, #id, onDelete: KeyAction.cascade)();

  /// The first date this price applies to.
  TextColumn get startDate => text().map(const DayConverter())();
  IntColumn get price => integer()();
  TextColumn get currency => text().withLength(min: 3, max: 3)();

  @override
  Set<Column> get primaryKey => {subscriptionId, startDate};
}

/// Always exactly one row.
@DataClassName('AppSettings')
class Settings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get defaultCurrency =>
      text().withLength(min: 3, max: 3).withDefault(const Constant('INR'))();

  /// The name of an `AppTheme`.
  TextColumn get theme => text().withDefault(const Constant('system'))();

  /// Minutes after midnight; 540 is 9:00.
  IntColumn get reminderMinute => integer().withDefault(const Constant(540))();
  BoolColumn get remindOnDay => boolean().withDefault(const Constant(true))();
  BoolColumn get remind3Days => boolean().withDefault(const Constant(true))();

  /// Semi-annual and annual plans only.
  BoolColumn get remind7Days => boolean().withDefault(const Constant(true))();
  BoolColumn get remindTrialEnd =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get lastBackupAt => dateTime().nullable()();
  TextColumn get dateFormat =>
      textEnum<DayFormat>().withDefault(Constant(DayFormat.dayFirst.name))();

  @override
  Set<Column> get primaryKey => {id};
}
