import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/cash_closures/cash_closure_models.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/shared/report_summary_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Conteo de cierres y cierres con diferencia.
class CashClosuresMetrics extends StatelessWidget {
  /// Crea las métricas.
  const new({required this.summary, super.key});

  /// Resumen filtrado.
  final CashClosuresSummaryData summary;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Align(
      alignment: Alignment.centerLeft,
      child: Wrap(
        spacing: TmSpacing.md,
        runSpacing: TmSpacing.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ReportSummaryCard(label: 'Cierres', value: '${summary.count}'),
          ReportSummaryCard(
            label: 'Con diferencia',
            value: '${summary.withDifference}',
            valueColor: summary.withDifference > 0 ? colors.error : null,
          ),
        ],
      ),
    );
  }
}
