import 'package:flutter/material.dart';

const List<String> _monthAbbreviations = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
];

/// Formatea una hora como `10:42 a. m.`.
String formatInvoicingTime(DateTime date) {
  final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final minute = date.minute.toString().padLeft(2, '0');
  final suffix = date.hour < 12 ? 'a. m.' : 'p. m.';
  return '$hour:$minute $suffix';
}

/// Formatea una fecha como `30 jun 2027`.
String formatInvoicingDate(DateTime date) {
  return '${date.day} ${_monthAbbreviations[date.month - 1]} ${date.year}';
}

/// Formatea una fecha corta como `30 jun`.
String formatInvoicingShortDate(DateTime date) {
  return '${date.day} ${_monthAbbreviations[date.month - 1]}';
}

/// Formatea un rango de fechas corto como `24 jun – 30 jun`.
String formatInvoicingShortDateRange(DateTimeRange range) {
  return '${formatInvoicingShortDate(range.start)} – ${formatInvoicingShortDate(range.end)}';
}

/// Formatea una hora en formato 24h como `10:38`.
String formatInvoicingTime24(DateTime date) {
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

/// Formatea fecha y hora como `15 nov 2026 · 10:38 a. m.`.
String formatInvoicingDateTime(DateTime date) {
  return '${formatInvoicingDate(date)} · ${formatInvoicingTime(date)}';
}

/// Indica si dos fechas corresponden al mismo día.
bool isSameInvoicingDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Formatea un entero con separador de miles (`1.248`).
String formatInvoicingNumber(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(digits[index]);
  }
  return value < 0 ? '-$buffer' : buffer.toString();
}
