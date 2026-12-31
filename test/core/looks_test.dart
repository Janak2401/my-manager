import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:manager/core/looks.dart';

void main() {
  final colors = [
    for (final c in pickableColors) ...[c.dark, c.light],
  ];

  test('every colour is there once, with the default among them', () {
    expect(colors.toSet(), hasLength(colors.length));
    expect(colors, contains(defaultColor));
  });

  test('colours saved by version 1 can still be picked', () {
    expect(
      colors,
      containsAll([
        0xFF2F5BD0, 0xFF0B7A75, 0xFF3B7A2A, 0xFF8A6100, 0xFFB4481E, //
        0xFFB3261E, 0xFFB0306A, 0xFF8A3A8F, 0xFF5B4BB5, 0xFF55627A,
      ]),
    );
  });

  test('icons are easy to see on every colour', () {
    for (final value in colors) {
      final color = Color(value);
      final a = color.computeLuminance() + 0.05;
      final b = markOn(color).computeLuminance() + 0.05;
      expect(a > b ? a / b : b / a, greaterThan(4.5), reason: '$color');
    }
  });
}
