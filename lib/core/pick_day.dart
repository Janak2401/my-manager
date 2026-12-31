import 'package:flutter/material.dart';

import 'day.dart';
import 'day_format.dart';

/// The date picker, with typed dates in [format].
Future<Day?> pickDay(
  BuildContext context, {
  required DayFormat format,
  required Day initial,
  required Day first,
  required Day last,
}) async {
  final picked = await showDatePicker(
    context: context,
    initialDate: initial.local,
    firstDate: first.local,
    lastDate: last.local,
    calendarDelegate: _TypedDates(format),
  );
  return picked == null ? null : Day.of(picked);
}

class _TypedDates extends GregorianCalendarDelegate {
  const _TypedDates(this._format);

  final DayFormat _format;

  @override
  String formatCompactDate(DateTime date, MaterialLocalizations _) =>
      _format.formatTyped(Day.of(date));

  @override
  DateTime? parseCompactDate(String? text, MaterialLocalizations _) =>
      text == null ? null : _format.parse(text)?.local;

  @override
  String dateHelpText(MaterialLocalizations _) => _format.hint;
}
