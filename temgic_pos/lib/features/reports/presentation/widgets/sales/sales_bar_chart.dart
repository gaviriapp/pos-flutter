import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/models/shared/report_bar_point.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/shared/report_bar_chart.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Gráfico de barras con las ventas diarias.
class SalesBarChart extends StatelessWidget {
  /// Crea el gráfico.
  const new({required this.days, super.key});

  /// Días a graficar.
  final List<SalesDayData> days;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ventas por día',
            style: tm.textTheme.subheadingSM.copyWith(
              fontWeight: TmFontWeights.bold,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: TmSpacing.lg),
          ReportBarChart(
            data: [
              for (final day in days)
                ReportBarPoint(
                  label: formatReportDate(day.date),
                  value: day.total.toDouble(),
                  tooltip: day.total.toCurrency(),
                ),
            ],
            yAxisFormatter: formatAxisCurrency,
          ),
        ],
      ),
    );
  }
}
