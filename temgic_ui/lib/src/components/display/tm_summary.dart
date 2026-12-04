import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_spacing.dart';
import 'models/tm_ticket_summary_row.dart';
import 'tm_perforated_divider.dart';

/// Resumen de montos interno de TEMGIC UI.
///
/// Widget compartido (no público) que renderiza una lista de
/// [TmTicketSummaryRow] más un bloque de total opcional. Lo reutilizan
/// `TmOrderTicket` y `TmPaymentSummary` para no duplicar la presentación.
class TmSummary extends StatelessWidget {
  /// Filas del resumen (sin el total)
  final List<TmTicketSummaryRow> rows;

  /// Etiqueta del total destacado
  final String totalLabel;

  /// Valor del total destacado (null = sin bloque de total)
  final String? totalValue;

  /// Caption bajo la etiqueta del total
  final String? totalCaption;

  /// Si muestra un divisor punteado antes del total
  final bool showTotalDivider;

  /// Padding del bloque
  final EdgeInsetsGeometry padding;

  const TmSummary({
    super.key,
    this.rows = const [],
    this.totalLabel = 'TOTAL',
    this.totalValue,
    this.totalCaption,
    this.showTotalDivider = false,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: TmSpacing.xxs / 2),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      row.label,
                      style: tm.textTheme.bodySM.copyWith(color: _rowColor(row.variant, tm, isLabel: true)),
                    ),
                  ),
                  Text(
                    row.value,
                    style: tm.textTheme.bodySMMedium.copyWith(color: _rowColor(row.variant, tm, isLabel: false)),
                  ),
                ],
              ),
            ),
          if (totalValue != null) ...[
            const SizedBox(height: TmSpacing.xs),
            if (showTotalDivider) ...[const TmPerforatedDivider(), const SizedBox(height: TmSpacing.xs)],
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        totalLabel.toUpperCase(),
                        style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
                      ),
                      if (totalCaption != null)
                        Text(totalCaption!, style: tm.textTheme.label.copyWith(color: colors.textTertiary)),
                    ],
                  ),
                ),
                Text(totalValue!, style: tm.textTheme.subheadingLG.copyWith(color: colors.textPrimary)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Color _rowColor(TmTicketSummaryRowVariant variant, TmThemeData tm, {required bool isLabel}) {
    final colors = tm.colors;
    return switch (variant) {
      TmTicketSummaryRowVariant.neutral => isLabel ? colors.textSecondary : colors.textPrimary,
      TmTicketSummaryRowVariant.discount => colors.success,
      TmTicketSummaryRowVariant.total => colors.textPrimary,
    };
  }
}
