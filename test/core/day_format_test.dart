import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/day_format.dart';

void main() {
  final day = Day(2027, 1, 6);

  test('writes dates in each format', () {
    expect(
      {for (final f in DayFormat.values) f: f.format(day)},
      {
        DayFormat.dayFirst: '06/01/2027',
        DayFormat.monthFirst: '01/06/2027',
        DayFormat.yearFirst: '2027-01-06',
        DayFormat.monthName: '6 Jan 2027',
      },
    );
  });

  test('reads back what it writes for typing', () {
    for (final format in DayFormat.values) {
      expect(format.parse(format.formatTyped(day)), day, reason: '$format');
    }
  });

  test('accepts other separators and single digits', () {
    for (final text in ['6/1/2027', '06-01-2027', '6.1.2027', ' 6 1 2027 ']) {
      expect(DayFormat.dayFirst.parse(text), day, reason: text);
    }
  });

  test('refuses text that is not a date in that order', () {
    for (final text in ['', '6/1', '6/1/27', '31/02/2027', '01/13/2027', 'x']) {
      expect(DayFormat.dayFirst.parse(text), isNull, reason: text);
    }
  });
}
