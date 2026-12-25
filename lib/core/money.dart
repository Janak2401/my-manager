import 'dart:math';

/// Amounts are whole minor units everywhere, such as paise or cents.

/// How many decimal places [currency] has. Most have two.
int minorDigits(String currency) => switch (currency) {
  'JPY' || 'KRW' || 'VND' => 0,
  'BHD' || 'KWD' || 'OMR' || 'JOD' || 'TND' => 3,
  _ => 2,
};

/// Converts [amount] of [currency] into [target], unrounded.
///
/// [rate] is how much of [target] one unit of [currency] buys: 84.5 for a
/// dollar in rupees. Returns null when a rate is needed but missing.
double? convert(
  int amount, {
  required String currency,
  required String target,
  required double? rate,
}) {
  if (currency == target) return amount.toDouble();
  if (rate == null) return null;
  return amount * rate * pow(10, minorDigits(target) - minorDigits(currency));
}
