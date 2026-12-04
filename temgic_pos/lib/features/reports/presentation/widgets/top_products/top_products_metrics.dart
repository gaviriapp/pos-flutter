import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/top_products/top_product_models.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/shared/report_summary_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Resumen del listado de productos más vendidos.
class TopProductsMetrics extends StatelessWidget {
  /// Crea las métricas.
  const new({required this.summary, super.key});

  /// Resumen filtrado.
  final TopProductsSummaryData summary;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Wrap(
        spacing: TmSpacing.md,
        runSpacing: TmSpacing.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ReportSummaryCard(label: 'Resultados', value: '${summary.resultCount}'),
          ReportSummaryCard(label: 'Unidades vendidas', value: '${summary.totalUnits}'),
        ],
      ),
    );
  }
}
