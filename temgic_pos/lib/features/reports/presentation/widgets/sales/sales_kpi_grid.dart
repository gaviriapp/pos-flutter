import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tarjetas de KPIs del resumen de ventas.
class SalesKpiGrid extends StatelessWidget {
  /// Crea la grilla de KPIs.
  const new({required this.summary, super.key});

  /// Resumen del período.
  final SalesSummaryData summary;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final cashPercentage = summary.totalSold == 0 ? 0 : (summary.cashTotal / summary.totalSold * 100).round();

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _SalesKpiCard(
              title: 'Total vendido',
              value: summary.totalSold.toCurrency(),
              valueColor: colors.primary,
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          Expanded(
            child: _SalesKpiCard(title: 'Ventas realizadas', value: '${summary.salesCount}'),
          ),
          const SizedBox(width: TmSpacing.md),
          Expanded(
            child: _SalesKpiCard(title: 'Promedio por venta', value: summary.averagePerSale.toCurrency()),
          ),
          const SizedBox(width: TmSpacing.md),
          Expanded(
            child: _PaymentMethodsCard(
              cashTotal: summary.cashTotal,
              transferTotal: summary.transferTotal,
              cashPercentage: cashPercentage,
              transferPercentage: 100 - cashPercentage,
            ),
          ),
        ],
      ),
    );
  }
}

class _SalesKpiCard extends StatelessWidget {
  const new({required this.title, required this.value, this.valueColor});

  final String title;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          const SizedBox(height: TmSpacing.xxs),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: tm.textTheme.headingLG.copyWith(
              fontSize: 28,
              fontWeight: TmFontWeights.bold,
              color: valueColor ?? colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodsCard extends StatelessWidget {
  const new({
    required this.cashTotal,
    required this.transferTotal,
    required this.cashPercentage,
    required this.transferPercentage,
  });

  final int cashTotal;
  final int transferTotal;
  final int cashPercentage;
  final int transferPercentage;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Métodos de pago', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          const SizedBox(height: TmSpacing.xs),
          _PaymentMethodRow(
            label: 'Efectivo',
            amount: cashTotal.toCurrency(),
            percentage: cashPercentage,
            color: colors.primary,
          ),
          const SizedBox(height: TmSpacing.xxs),
          _PaymentMethodRow(
            label: 'Transferencia',
            amount: transferTotal.toCurrency(),
            percentage: transferPercentage,
            color: colors.secondary,
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodRow extends StatelessWidget {
  const new({required this.label, required this.amount, required this.percentage, required this.color});

  final String label;
  final String amount;
  final int percentage;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: TmSpacing.xs),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Text(
            '$amount · $percentage%',
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: tm.textTheme.label.copyWith(color: colors.textPrimary),
          ),
        ),
      ],
    );
  }
}
