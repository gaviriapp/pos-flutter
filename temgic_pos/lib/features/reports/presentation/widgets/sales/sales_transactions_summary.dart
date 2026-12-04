import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/shared/report_summary_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Resumen del listado de transacciones.
class SalesTransactionsSummary extends StatelessWidget {
  /// Crea el resumen.
  const new({required this.summary, this.activeDayLabel, super.key});

  /// Resumen del filtro.
  final SalesTransactionsSummaryData summary;

  /// Etiqueta del día activo, si hay uno.
  final String? activeDayLabel;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Wrap(
      spacing: TmSpacing.md,
      runSpacing: TmSpacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ReportSummaryCard(label: 'Ventas', value: '${summary.salesCount}'),
        ReportSummaryCard(label: 'Total vendido', value: summary.totalSold.toCurrency(), valueColor: tm.colors.primary),
        if (activeDayLabel != null)
          TmBadge(label: 'Día: $activeDayLabel', variant: TmBadgeVariant.primary, style: TmBadgeStyle.soft),
      ],
    );
  }
}
