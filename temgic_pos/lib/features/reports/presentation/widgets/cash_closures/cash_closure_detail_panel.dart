import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/cash_closures/cash_closure_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel lateral con el detalle del cierre seleccionado.
class CashClosureDetailPanel extends StatelessWidget {
  /// Crea el panel.
  const new({
    required this.detail,
    required this.onClose,
    required this.onOpenMovements,
    required this.onViewSales,
    super.key,
  });

  /// Detalle del cierre.
  final CashClosureDetailData detail;

  /// Callback para cerrar el panel.
  final VoidCallback onClose;

  /// Callback para abrir los movimientos.
  final VoidCallback onOpenMovements;

  /// Callback para ver las ventas.
  final VoidCallback onViewSales;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(TmRadius.lg),
        border: Border.all(color: colors.borderSubtle),
        boxShadow: tm.shadows.sm,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(TmSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Header(detail: detail, onClose: onClose),
            const SizedBox(height: TmSpacing.md),
            _Metadata(detail: detail),
            const SizedBox(height: TmSpacing.lg),
            _CashReconciliation(detail: detail, onOpenMovements: onOpenMovements),
            const SizedBox(height: TmSpacing.lg),
            _SalesSection(detail: detail),
            const SizedBox(height: TmSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: TmButton(label: 'Ver ventas', variant: TmButtonVariant.outlined, onPressed: onViewSales),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const new({required this.detail, required this.onClose});

  final CashClosureDetailData detail;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Text(
            'Cierre #${detail.number}',
            style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
        ),
        TmIconButton(icon: Icons.close, tooltip: 'Cerrar', onPressed: onClose),
      ],
    );
  }
}

class _Metadata extends StatelessWidget {
  const new({required this.detail});

  final CashClosureDetailData detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _InfoLine(label: 'Responsable', value: detail.responsible),
        const SizedBox(height: TmSpacing.xxs),
        _InfoLine(
          label: 'Apertura',
          value: '${formatReportDate(detail.openedAt)} ${formatReportTime(detail.openedAt)}',
        ),
        const SizedBox(height: TmSpacing.xxs),
        _InfoLine(label: 'Cierre', value: '${formatReportDate(detail.closedAt)} ${formatReportTime(detail.closedAt)}'),
      ],
    );
  }
}

class _InfoLine extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
        ),
        Text(value, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
      ],
    );
  }
}

class _CashReconciliation extends StatelessWidget {
  const new({required this.detail, required this.onOpenMovements});

  final CashClosureDetailData detail;
  final VoidCallback onOpenMovements;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Cuadre de efectivo',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.sm),
        _AmountLine(label: 'Base inicial', value: detail.baseAmount.toCurrency()),
        _AmountLine(label: 'Ventas en efectivo', value: '+${detail.cashSales.toCurrency()}'),
        _AmountLine(label: 'Ingresos manuales', value: '+${detail.manualIncome.toCurrency()}'),
        _AmountLine(label: 'Salidas manuales', value: '-${detail.manualExpenses.toCurrency()}'),
        Divider(height: TmSpacing.lg, color: colors.divider),
        _AmountLine(label: 'Efectivo esperado', value: detail.expectedCash.toCurrency(), emphasized: true),
        _AmountLine(label: 'Efectivo contado', value: detail.countedCash.toCurrency(), emphasized: true),
        const SizedBox(height: TmSpacing.sm),
        _DifferenceAlert(detail: detail),
        const SizedBox(height: TmSpacing.xs),
        Align(
          alignment: Alignment.centerLeft,
          child: TmButton(
            label: 'Ver movimientos',
            variant: TmButtonVariant.ghost,
            size: TmButtonSize.small,
            prefixIcon: const Icon(Icons.receipt_long_outlined),
            onPressed: onOpenMovements,
          ),
        ),
      ],
    );
  }
}

class _AmountLine extends StatelessWidget {
  const new({required this.label, required this.value, this.emphasized = false});

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final labelStyle = emphasized
        ? tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)
        : tm.textTheme.bodySM.copyWith(color: colors.textSecondary);
    final valueStyle = emphasized
        ? tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)
        : tm.textTheme.bodySM.copyWith(color: colors.textPrimary);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: TmSpacing.xxs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: labelStyle)),
          Text(value, style: valueStyle),
        ],
      ),
    );
  }
}

class _DifferenceAlert extends StatelessWidget {
  const new({required this.detail});

  final CashClosureDetailData detail;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final (background, foreground, icon, label) = switch (detail.differenceType) {
      CashClosureDifferenceType.short => (
        colors.errorSubtle,
        colors.error,
        Icons.error_outline,
        'Faltante ${detail.difference.toCurrency()}',
      ),
      CashClosureDifferenceType.over => (
        colors.warningSubtle,
        colors.warning,
        Icons.warning_amber_outlined,
        'Sobrante ${detail.difference.toCurrency()}',
      ),
      CashClosureDifferenceType.exact => (
        colors.successSubtle,
        colors.success,
        Icons.check_circle_outline,
        'Cuadre exacto',
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(TmRadius.md)),
      child: Row(
        children: [
          Icon(icon, color: foreground, size: TmSizes.iconSm),
          const SizedBox(width: TmSpacing.xs),
          Text(
            label,
            style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: foreground),
          ),
        ],
      ),
    );
  }
}

class _SalesSection extends StatelessWidget {
  const new({required this.detail});

  final CashClosureDetailData detail;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Ventas del turno',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.sm),
        Text('${detail.salesCount} ventas', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
        const SizedBox(height: TmSpacing.xs),
        _AmountLine(label: 'Efectivo', value: detail.cashSalesTotal.toCurrency()),
        _AmountLine(label: 'Transferencia', value: detail.transferSalesTotal.toCurrency()),
        Divider(height: TmSpacing.lg, color: colors.divider),
        _AmountLine(label: 'Total vendido', value: detail.totalSold.toCurrency(), emphasized: true),
      ],
    );
  }
}
