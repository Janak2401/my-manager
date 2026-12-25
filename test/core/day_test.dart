import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';

void main() {
  test('reads and writes YYYY-MM-DD', () {
    expect(Day.parse('2027-01-05'), Day(2027, 1, 5));
    expect(Day(2027, 1, 5).toString(), '2027-01-05');
    expect(() => Day.parse('5 Jan 2027'), throwsFormatException);
  });

  test('rejects dates that do not exist', () {
    expect(() => Day(2027, 2, 29), throwsArgumentError);
    expect(() => Day.parse('2027-02-30'), throwsArgumentError);
    expect(Day(2028, 2, 29).day, 29);
  });

  test('uses the date on the local clock, even just before midnight', () {
    expect(Day.of(DateTime(2026, 12, 31, 23, 59)), Day(2026, 12, 31));
  });

  test('counts days across years', () {
    expect(Day(2026, 12, 25).daysUntil(Day(2027, 1, 16)), 22);
    expect(Day(2027, 1, 1).daysUntil(Day(2026, 12, 31)), -1);
    expect(Day(2028, 2, 28).addDays(2), Day(2028, 3, 1));
  });
}
