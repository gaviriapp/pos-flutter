import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla de detalle por día del reporte de ventas.
class SalesDayTable extends StatelessWidget {
  /// Crea la tabla.
  const new({required this.days, required this.onViewDay, super.key});

  /// Días a listar.
  final List<SalesDayData> days;

  /// Callback para abrir las ventas de un día.
  final ValueChanged<SalesDayData> onViewDay;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final totalSales = days.fold<int>(0, (sum, day) => sum + day.salesCount);
    final totalCash = days.fold<int>(0, (sum, day) => sum + day.cash);
    final totalTransfer = days.fold<int>(0, (sum, day) => sum + day.transfer);

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Detalle por día',
            style: tm.textTheme.subheadingSM.copyWith(
              fontWeight: TmFontWeights.bold,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: TmSpacing.sm),
          TmTable(
            columns: const [
              TmTableColumn(label: 'Fecha', flex: 2),
              TmTableColumn(label: 'Ventas', alignment: Alignment.center),
              TmTableColumn(label: 'Efectivo', flex: 2, alignment: Alignment.centerRight),
              TmTableColumn(label: 'Transferencia', flex: 2, alignment: Alignment.centerRight),
              TmTableColumn(label: 'Total', flex: 2, alignment: Alignment.centerRight),
              TmTableColumn(label: '', flex: 2, alignment: Alignment.center),
            ],
            rows: [
              for (final day in days)
                TmTableRow(
                  cells: [
                    Text(formatReportDate(day.date), style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
                    Text('${day.salesCount}', style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
                    Text(day.cash.toCurrency(), style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
                    Text(day.transfer.toCurrency(), style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
                    Text(day.total.toCurrency(), style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary)),
                    TmButton(
                      label: 'Ver ventas',
                      variant: TmButtonVariant.ghost,
                      size: TmButtonSize.small,
                      onPressed: () => onViewDay(day),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: TmSpacing.xs),
          _DayTotalsRow(
            totalSales: totalSales,
            totalCash: totalCash,
            totalTransfer: totalTransfer,
            total: totalCash + totalTransfer,
          ),
        ],
      ),
    );
  }
}

class _DayTotalsRow extends StatelessWidget {
  const new({required this.totalSales, required this.totalCash, required this.totalTransfer, required this.total});

  final int totalSales;
  final int totalCash;
  final int totalTransfer;
  final int total;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final style = tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      decoration: BoxDecoration(color: colors.surfaceVariant, borderRadius: BorderRadius.circular(TmRadius.md)),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text('Total', style: style)),
          Expanded(
            child: Text('$totalSales', textAlign: TextAlign.center, style: style),
          ),
          Expanded(flex: 2, child: Text(totalCash.toCurrency(), textAlign: TextAlign.right, style: style)),
          Expanded(flex: 2, child: Text(totalTransfer.toCurrency(), textAlign: TextAlign.right, style: style)),
          Expanded(
            flex: 2,
            child: Text(
              total.toCurrency(),
              textAlign: TextAlign.right,
              style: style.copyWith(color: colors.primary),
            ),
          ),
          const Expanded(flex: 2, child: SizedBox.shrink()),
        ],
      ),
    );
  }
}
