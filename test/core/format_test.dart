import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/day.dart';
import 'package:manager/core/format.dart';

void main() {
  test('money shows its symbol, grouping and only the decimals it has', () {
    expect(formatMoney(19900, 'INR'), '₹199');
    expect(formatMoney(15000050, 'INR'), '₹1,50,000.50');
    expect(formatMoney(1099, 'USD'), r'$10.99');
    expect(formatMoney(1500, 'JPY'), '¥1,500');
  });

  test('amounts survive going into a field and back', () {
    for (final (amount, currency) in [
      (0, 'INR'),
      (5, 'INR'),
      (19950, 'INR'),
      (1500, 'JPY'),
    ]) {
      expect(parseAmount(amountText(amount, currency), currency), amount);
    }
  });

  test('reads typed amounts and refuses anything unclear', () {
    expect(parseAmount('1,499', 'INR'), 149900);
    expect(parseAmount('199.5', 'INR'), 19950);
    expect(parseAmount('199.', 'INR'), 19900);
    expect(parseAmount('150', 'JPY'), 150);
    for (final text in ['', 'abc', '-5', '1.234', '1.2.3', '.']) {
      expect(parseAmount(text, 'INR'), isNull, reason: text);
    }
    expect(parseAmount('1.5', 'JPY'), isNull);
  });

  test('dates and rates read naturally', () {
    final today = Day(2026, 12, 25);
    expect(formatDay(today), '25 Dec 2026');
    expect(relativeDay(today, today), 'Today');
    expect(relativeDay(today.addDays(1), today), 'Tomorrow');
    expect(relativeDay(today.addDays(22), today), 'In 22 days');
    expect(relativeDay(today.addDays(-3), today), '3 days ago');
    expect(formatRate(1 / 85), '0.0117647');
    expect(formatRate(85.5), '85.5');
  });
}
