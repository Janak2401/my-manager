/// A calendar date with no time and no time zone.
///
/// Renewal dates use this instead of [DateTime] so that a phone changing time
/// zone can never move a renewal to another day.
class Day implements Comparable<Day> {
  /// Throws if the date does not exist, such as 30 February.
  Day(int year, int month, int day) : _utc = DateTime.utc(year, month, day) {
    if (_utc.year != year || _utc.month != month || _utc.day != day) {
      throw ArgumentError('Not a real date: $year-$month-$day');
    }
  }

  Day._(this._utc);

  /// The date [time] shows on the local clock.
  factory Day.of(DateTime time) => Day(time.year, time.month, time.day);

  factory Day.today() => Day.of(DateTime.now());

  /// Reads the `YYYY-MM-DD` form written by [toString].
  factory Day.parse(String text) {
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(text);
    if (match == null) throw FormatException('Expected YYYY-MM-DD', text);
    return Day(
      int.parse(match[1]!),
      int.parse(match[2]!),
      int.parse(match[3]!),
    );
  }

  final DateTime _utc;

  int get year => _utc.year;
  int get month => _utc.month;
  int get day => _utc.day;

  /// Midnight on this date, for date pickers and formatting.
  DateTime get local => DateTime(year, month, day);

  Day addDays(int count) => Day._(DateTime.utc(year, month, day + count));

  /// Whole days from this date until [other]; negative if [other] is earlier.
  int daysUntil(Day other) => other._utc.difference(_utc).inDays;

  bool isSameMonth(Day other) => year == other.year && month == other.month;

  bool operator <(Day other) => compareTo(other) < 0;
  bool operator <=(Day other) => compareTo(other) <= 0;
  bool operator >(Day other) => compareTo(other) > 0;
  bool operator >=(Day other) => compareTo(other) >= 0;

  @override
  int compareTo(Day other) => _utc.compareTo(other._utc);

  @override
  bool operator ==(Object other) => other is Day && _utc == other._utc;

  @override
  int get hashCode => _utc.hashCode;

  @override
  String toString() {
    String pad(int value, int width) => value.toString().padLeft(width, '0');
    return '${pad(year, 4)}-${pad(month, 2)}-${pad(day, 2)}';
  }
}
