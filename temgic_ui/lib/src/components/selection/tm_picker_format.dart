import 'package:flutter/material.dart';

/// Formatos internos de los pickers de TEMGIC UI.
///
/// Fecha `dd/MM/yyyy` y hora 12h (AM/PM).
String formatTmDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day/$month/${date.year}';
}

String formatTmDateRange(DateTimeRange range) {
  return '${formatTmDate(range.start)} - ${formatTmDate(range.end)}';
}

String formatTmTime(TimeOfDay time) {
  final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.period == DayPeriod.am ? 'AM' : 'PM';
  return '$hour:$minute $period';
}
