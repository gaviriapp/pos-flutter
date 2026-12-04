import 'package:flutter/material.dart';

import '../display/models/tm_ticket_summary_row.dart';
import '../display/tm_summary.dart';

/// Resumen de pago de TEMGIC UI (montos de cobro).
///
/// Muestra filas de montos (recibido, cambio, saldo...) reutilizando
/// [TmTicketSummaryRow] y un bloque de total destacado. Es solo UI: el
/// consumidor calcula y formatea los valores.
///
/// Para el desglose del pedido (subtotal, IVA, total) usa el resumen de
/// `TmOrderTicket`; este componente es para cómo se paga.
///
/// ## Ejemplo:
/// ```dart
/// TmPaymentSummary(
///   rows: const [
///     TmTicketSummaryRow(label: 'Total', value: '\$19.04'),
///     TmTicketSummaryRow(label: 'Recibido', value: '\$20.00'),
///   ],
///   totalLabel: 'Cambio',
///   totalValue: '\$0.96',
/// )
/// ```
class TmPaymentSummary extends StatelessWidget {
  /// Filas del resumen (sin el total)
  final List<TmTicketSummaryRow> rows;

  /// Etiqueta del total destacado
  final String totalLabel;

  /// Valor del total destacado (null = sin bloque de total)
  final String? totalValue;

  /// Caption bajo la etiqueta del total
  final String? totalCaption;

  /// Padding del bloque
  final EdgeInsetsGeometry padding;

  const TmPaymentSummary({
    super.key,
    this.rows = const [],
    this.totalLabel = 'TOTAL',
    this.totalValue,
    this.totalCaption,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return TmSummary(
      rows: rows,
      totalLabel: totalLabel,
      totalValue: totalValue,
      totalCaption: totalCaption,
      showTotalDivider: true,
      padding: padding,
    );
  }
}
