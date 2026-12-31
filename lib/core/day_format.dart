import 'package:intl/intl.dart';

import 'day.dart';

/// How dates are written. The names are saved in the database, so never rename
/// or remove one.
enum DayFormat {
  dayFirst('dd/MM/yyyy'),
  monthFirst('MM/dd/yyyy'),
  yearFirst('yyyy-MM-dd'),

  /// Typed as [dayFirst], since the number keyboard has no letters.
  monthName('d MMM y');

  const DayFormat(this._pattern);

  final String _pattern;

  String get _typedPattern => this == monthName ? dayFirst._pattern : _pattern;

  /// Such as dd/mm/yyyy, to show what to type.
  String get hint => _typedPattern.toLowerCase();

  String format(Day day) => DateFormat(_pattern).format(day.local);

  /// The form a person can type and [parse] reads.
  String formatTyped(Day day) => DateFormat(_typedPattern).format(day.local);

  /// Reads a typed date. Any usual separator will do. Returns null if it is
  /// not a real date in this order.
  Day? parse(String text) {
    final parts = text.trim().split(RegExp(r'[/\-. ]'));
    if (parts.length != 3) return null;
    final (day, month, year) = switch (this) {
      dayFirst || monthName => (parts[0], parts[1], parts[2]),
      monthFirst => (parts[1], parts[0], parts[2]),
      yearFirst => (parts[2], parts[1], parts[0]),
    };
    try {
      return Day.parse('$year-${month.padLeft(2, '0')}-${day.padLeft(2, '0')}');
    } catch (_) {
      return null;
    }
  }
}
