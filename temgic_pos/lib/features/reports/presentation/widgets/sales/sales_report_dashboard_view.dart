import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_bar_chart.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_day_table.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_kpi_grid.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/sales_period_filter.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Vista general del reporte de ventas.
class SalesReportDashboardView extends StatelessWidget {
  /// Crea la vista.
  const new({
    required this.summary,
    required this.period,
    required this.dateRange,
    required this.onPeriodChanged,
    required this.onDateRangeChanged,
    required this.onViewDay,
    super.key,
  });

  /// Resumen del período.
  final SalesSummaryData summary;

  /// Preset de período seleccionado.
  final SalesPeriodPreset period;

  /// Rango de fechas seleccionado.
  final DateTimeRange dateRange;

  /// Callback al cambiar el período.
  final ValueChanged<SalesPeriodPreset> onPeriodChanged;

  /// Callback al cambiar el rango de fechas.
  final ValueChanged<DateTimeRange?> onDateRangeChanged;

  /// Callback para abrir las ventas de un día.
  final ValueChanged<SalesDayData> onViewDay;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SalesPeriodFilter(
            period: period,
            dateRange: dateRange,
            onPeriodChanged: onPeriodChanged,
            onDateRangeChanged: onDateRangeChanged,
          ),
          const SizedBox(height: TmSpacing.lg),
          SalesKpiGrid(summary: summary),
          const SizedBox(height: TmSpacing.lg),
          SalesBarChart(days: summary.days),
          const SizedBox(height: TmSpacing.lg),
          SalesDayTable(days: summary.days, onViewDay: onViewDay),
          const SizedBox(height: TmSpacing.lg),
        ],
      ),
    );
  }
}
