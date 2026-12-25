import 'package:intl/intl.dart';

import 'day.dart';
import 'money.dart';

/// Currencies offered in the app: code, symbol and name.
const currencies = <String, (String, String)>{
  'INR': ('₹', 'Indian rupee'),
  'USD': (r'$', 'US dollar'),
  'EUR': ('€', 'Euro'),
  'GBP': ('£', 'British pound'),
  'AED': ('AED ', 'UAE dirham'),
  'AUD': (r'A$', 'Australian dollar'),
  'CAD': (r'C$', 'Canadian dollar'),
  'JPY': ('¥', 'Japanese yen'),
  'SGD': (r'S$', 'Singapore dollar'),
};

String currencySymbol(String currency) =>
    currencies[currency]?.$1 ?? '$currency ';

/// Such as ₹1,50,000 or $10.99. Decimals show only when there are any.
String formatMoney(int amount, String currency) {
  final digits = minorDigits(currency);
  final unit = _power(digits);
  return NumberFormat.currency(
    locale: currency == 'INR' ? 'en_IN' : 'en_US',
    symbol: currencySymbol(currency),
    decimalDigits: amount % unit == 0 ? 0 : digits,
  ).format(amount / unit);
}

/// The text to put in an amount field, without a symbol or separators.
String amountText(int amount, String currency) {
  final digits = minorDigits(currency);
  final unit = _power(digits);
  final whole = '${amount ~/ unit}';
  final rest = amount % unit;
  return rest == 0 ? whole : '$whole.${'$rest'.padLeft(digits, '0')}';
}

/// Reads a typed amount into minor units. Returns null if it is not a valid
/// amount in [currency].
int? parseAmount(String text, String currency) {
  final digits = minorDigits(currency);
  final match = RegExp(
    r'^(\d{1,10})(?:\.(\d*))?$',
  ).firstMatch(text.trim().replaceAll(',', ''));
  if (match == null) return null;
  final decimals = match[2] ?? '';
  if (decimals.length > digits) return null;
  return int.parse(match[1]!) * _power(digits) +
      int.parse(decimals.padRight(digits, '0').padLeft(1, '0'));
}

/// An exchange rate, rounded to six digits for reading.
String formatRate(double rate) =>
    '${double.parse(rate.toStringAsPrecision(6))}';

int _power(int digits) {
  var result = 1;
  for (var i = 0; i < digits; i++) {
    result *= 10;
  }
  return result;
}

/// Such as 16 Jan 2027.
String formatDay(Day day) => DateFormat('d MMM y').format(day.local);

/// Such as "In 22 days", counted from [today].
String relativeDay(Day day, Day today) => switch (today.daysUntil(day)) {
  0 => 'Today',
  1 => 'Tomorrow',
  -1 => 'Yesterday',
  final days when days > 0 => 'In $days days',
  final days => '${-days} days ago',
};
