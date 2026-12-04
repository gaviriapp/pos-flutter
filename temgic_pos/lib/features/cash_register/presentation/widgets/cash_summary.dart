import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/cash_register/presentation/models/close_register_summary.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Resumen financiero del cierre de caja.
class CashSummary extends StatelessWidget {
  /// Crea el [CashSummary].
  const new({required this.summary, super.key});

  /// Datos del turno a resumir.
  final CloseRegisterSummary summary;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Resumen del efectivo',
          style: tm.textTheme.subheadingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.md),
        _CashSummaryRow(label: 'Base inicial', value: summary.initialBase.toCurrency()),
        _CashSummaryRow(
          label: 'Ventas en efectivo',
          value: '+${summary.cashSales.toCurrency()}',
          valueColor: colors.success,
        ),
        _CashSummaryRow(
          label: 'Ingresos adicionales',
          value: '+${summary.additionalIncome.toCurrency()}',
          valueColor: colors.success,
        ),
        _CashSummaryRow(
          label: 'Salidas de efectivo',
          value: (-summary.cashExpenses).toCurrency(),
          valueColor: colors.error,
        ),
        const SizedBox(height: TmSpacing.sm),
        _ExpectedCashRow(value: summary.expectedCash.toCurrency()),
        const SizedBox(height: TmSpacing.md),
        _TransfersInfo(amount: summary.transfers.toCurrency()),
      ],
    );
  }
}

/// Fila de un concepto del resumen de efectivo.
class _CashSummaryRow extends StatelessWidget {
  const new({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: TmSpacing.xxs),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          ),
          Text(value, style: tm.textTheme.bodySMMedium.copyWith(color: valueColor ?? colors.textPrimary)),
        ],
      ),
    );
  }
}

/// Total destacado de efectivo esperado.
class _ExpectedCashRow extends StatelessWidget {
  const new({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      decoration: BoxDecoration(color: colors.primarySubtle, borderRadius: BorderRadius.circular(TmRadius.md)),
      child: Row(
        children: [
          Expanded(
            child: Text('Efectivo esperado', style: tm.textTheme.bodySemiBold.copyWith(color: colors.primary)),
          ),
          Text(
            value,
            style: tm.textTheme.subheadingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.primary),
          ),
        ],
      ),
    );
  }
}

/// Bloque informativo de las ventas por transferencia.
class _TransfersInfo extends StatelessWidget {
  const new({required this.amount});

  final String amount;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      padding: const EdgeInsets.all(TmSpacing.md),
      decoration: BoxDecoration(color: colors.surfaceVariant, borderRadius: BorderRadius.circular(TmRadius.md)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.account_balance_outlined, size: TmSizes.iconLg, color: colors.primary),
          const SizedBox(width: TmSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Ventas por transferencia', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
                const SizedBox(height: TmSpacing.xxs),
                Text(
                  'No se incluyen en el efectivo contado',
                  style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.sm),
          Text(amount, style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
        ],
      ),
    );
  }
}
