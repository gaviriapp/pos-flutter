import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/cash_register/data/mock_shift.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Cabecera del turno activo: información general y tarjetas de métricas.
class ActiveShiftHeader extends StatelessWidget {
  /// Crea el [ActiveShiftHeader].
  const new({required this.shift, super.key});

  /// Datos del turno a mostrar.
  final MockShift shift;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: _ShiftInfo(shift: shift)),
        const SizedBox(width: TmSpacing.xl),
        Expanded(flex: 7, child: _ShiftMetrics(shift: shift)),
      ],
    );
  }
}

/// Información general del turno (título, apertura y responsable).
class _ShiftInfo extends StatelessWidget {
  const new({required this.shift});

  final MockShift shift;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Caja en curso',
          style: tm.textTheme.headingXL.copyWith(fontWeight: FontWeight.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xs),
        Text(
          'Turno abierto de las ${shift.openedAtLabel}',
          style: tm.textTheme.bodyMedium.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: TmSpacing.sm),
        Text(shift.cashierName, style: tm.textTheme.bodySemiBold.copyWith(color: colors.primary)),
      ],
    );
  }
}

/// Fila de tarjetas de métricas del turno.
class _ShiftMetrics extends StatelessWidget {
  const new({required this.shift});

  final MockShift shift;

  static const String _iconAsset = 'assets/images/cash_register.webp';
  static const double _cardWidth = 200;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.topRight,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TmMetricCard(
            title: 'Base inicial',
            value: shift.initialBase.toCurrency(),
            iconAsset: _iconAsset,
            width: _cardWidth,
          ),
          const SizedBox(width: TmSpacing.md),
          TmMetricCard(
            title: 'Ventas en efectivo',
            value: shift.cashSales.toCurrency(),
            iconAsset: _iconAsset,
            width: _cardWidth,
          ),
          const SizedBox(width: TmSpacing.md),
          TmMetricCard(
            title: 'Transferencias',
            value: shift.transfers.toCurrency(),
            iconAsset: _iconAsset,
            width: _cardWidth,
          ),
          const SizedBox(width: TmSpacing.md),
          TmMetricCard(
            title: 'Total vendido',
            value: shift.totalSold.toCurrency(),
            iconAsset: _iconAsset,
            variant: TmMetricCardVariant.primary,
            width: _cardWidth,
          ),
        ],
      ),
    );
  }
}
