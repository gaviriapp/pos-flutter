import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/summary/invoicing_metric.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card con el resumen de emisión del día.
class InvoicingEmissionCard extends StatelessWidget {
  /// Crea el card.
  const new({required this.validated, required this.pending, required this.error, super.key});

  /// Facturas validadas.
  final int validated;

  /// Facturas pendientes.
  final int pending;

  /// Facturas con error.
  final int error;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.md, TmSpacing.md, TmSpacing.sm),
            child: Text(
              'Emisión de hoy',
              style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(TmSpacing.md, 0, TmSpacing.md, TmSpacing.md),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: InvoicingMetric(value: formatInvoicingNumber(validated), label: 'Validadas'),
                  ),
                  VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                  Expanded(
                    child: InvoicingMetric(value: formatInvoicingNumber(pending), label: 'Pendientes'),
                  ),
                  VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                  Expanded(
                    child: InvoicingMetric(
                      value: formatInvoicingNumber(error),
                      label: 'Con error',
                      valueColor: error > 0 ? colors.error : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
