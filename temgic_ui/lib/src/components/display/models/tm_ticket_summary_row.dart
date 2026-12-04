import 'package:flutter/foundation.dart';

/// Variante de una fila del desglose de precios de `TmOrderTicket`.
enum TmTicketSummaryRowVariant {
  /// Fila normal (ej. `Subtotal`, `IVA (19%)`, `Addons`)
  neutral,

  /// Fila de descuento (ej. `Promo (10%)`, en verde)
  discount,

  /// Fila destacada (ej. un subtotal intermedio)
  total,
}

/// Fila del desglose de precios de `TmOrderTicket`.
///
/// El design system no calcula impuestos ni totales: el consumidor arma las
/// filas (incluyendo el IVA) con su etiqueta y valor ya formateados.
@immutable
class TmTicketSummaryRow {
  const TmTicketSummaryRow({
    required this.label,
    required this.value,
    this.variant = TmTicketSummaryRowVariant.neutral,
  });

  /// Etiqueta de la fila (ej. `IVA (19%)`)
  final String label;

  /// Valor ya formateado (ej. `$1.54`)
  final String value;

  /// Variante visual de la fila
  final TmTicketSummaryRowVariant variant;
}
