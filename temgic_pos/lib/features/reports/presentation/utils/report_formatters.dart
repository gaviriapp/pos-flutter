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

/// Formatea una fecha como `23 oct 2026`.
String formatReportDate(DateTime date) {
  return '${date.day} ${_monthAbbreviations[date.month - 1]} ${date.year}';
}

/// Formatea una hora como `18:05`.
String formatReportTime(DateTime date) {
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

/// Formatea una fecha y hora como `29 oct 2026 · 18:05`.
String formatReportDateTime(DateTime date) {
  return '${formatReportDate(date)} · ${formatReportTime(date)}';
}

/// Formatea un rango de fechas como `23 oct 2026 – 29 oct 2026`.
String formatReportDateRange(DateTimeRange range) {
  return '${formatReportDate(range.start)} – ${formatReportDate(range.end)}';
}

/// Formatea un monto de forma compacta para gráficos: `$800k`, `$1.2M`.
String formatCompactCurrency(int value) {
  if (value >= 1000000) {
    final millions = value / 1000000;
    final decimals = millions.truncateToDouble() == millions ? 0 : 1;
    return '\$${millions.toStringAsFixed(decimals)}M';
  }
  if (value >= 1000) {
    final thousands = value / 1000;
    final decimals = thousands.truncateToDouble() == thousands ? 0 : 1;
    return '\$${thousands.toStringAsFixed(decimals)}k';
  }
  return '\$$value';
}

/// Formatea un valor del eje Y con separador de miles (`500.000`).
String formatAxisCurrency(double value) {
  final integer = value.round();
  if (integer == 0) {
    return '0';
  }

  final digits = integer.abs().toString();
  final buffer = StringBuffer();
  for (var index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(digits[index]);
  }
  return integer < 0 ? '-$buffer' : buffer.toString();
}

/// Indica si dos fechas corresponden al mismo día.
bool isSameReportDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}
