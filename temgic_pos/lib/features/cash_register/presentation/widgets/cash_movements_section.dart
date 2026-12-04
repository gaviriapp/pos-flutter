import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/cash_register/data/mock_shift.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Sección de movimientos de efectivo del turno activo.
class CashMovementsSection extends StatelessWidget {
  /// Crea el [CashMovementsSection].
  const new({required this.movements, super.key});

  /// Movimientos del turno.
  final List<MockCashMovement> movements;

  int get _incomeTotal => movements
      .where((movement) => movement.type == CashMovementType.income)
      .fold(0, (total, movement) => total + movement.amount);

  int get _expenseTotal => movements
      .where((movement) => movement.type == CashMovementType.expense)
      .fold(0, (total, movement) => total + movement.amount);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: _MovementsTitle(count: movements.length)),
            _MovementsTotals(income: _incomeTotal, expense: _expenseTotal),
          ],
        ),
        const SizedBox(height: TmSpacing.md),
        Expanded(
          child: SingleChildScrollView(
            child: TmTable(
              columns: const [
                TmTableColumn(label: 'Hora'),
                TmTableColumn(label: 'Motivo', flex: 3),
                TmTableColumn(label: 'Tipo', flex: 2, alignment: Alignment.center),
                TmTableColumn(label: 'Medio', flex: 2, alignment: Alignment.center),
                TmTableColumn(label: 'Valor', flex: 2, alignment: Alignment.centerRight),
              ],
              rows: [
                for (final movement in movements)
                  TmTableRow(
                    cells: [
                      _MovementTime(time: movement.time),
                      _MovementReason(reason: movement.reason),
                      _MovementTypeBadge(type: movement.type),
                      _MovementMediumText(medium: movement.medium),
                      _MovementValue(movement: movement),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Hora del movimiento.
class _MovementTime extends StatelessWidget {
  const new({required this.time});

  final String time;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(time, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary));
  }
}

/// Motivo del movimiento.
class _MovementReason extends StatelessWidget {
  const new({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(reason, style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.textPrimary));
  }
}

/// Badge de tipo de movimiento (ingreso/salida).
class _MovementTypeBadge extends StatelessWidget {
  const new({required this.type});

  final CashMovementType type;

  @override
  Widget build(BuildContext context) {
    final isIncome = type == CashMovementType.income;

    return TmBadge(
      label: type.label,
      variant: isIncome ? TmBadgeVariant.success : TmBadgeVariant.error,
      style: TmBadgeStyle.soft,
    );
  }
}

/// Medio de pago del movimiento.
class _MovementMediumText extends StatelessWidget {
  const new({required this.medium});

  final CashMovementMedium medium;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(medium.label, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary));
  }
}

/// Valor firmado y coloreado del movimiento.
class _MovementValue extends StatelessWidget {
  const new({required this.movement});

  final MockCashMovement movement;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isIncome = movement.type == CashMovementType.income;
    final signedValue = isIncome ? movement.amount : -movement.amount;
    final formattedValue = isIncome ? '+${signedValue.toCurrency()}' : signedValue.toCurrency();

    return Text(
      formattedValue,
      style: tm.textTheme.bodySMMedium.copyWith(color: isIncome ? colors.success : colors.error),
    );
  }
}

/// Título y contador de movimientos.
class _MovementsTitle extends StatelessWidget {
  const new({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final label = count == 1 ? '1 movimiento' : '$count movimientos';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Movimientos de efectivo',
          style: tm.textTheme.subheadingLG.copyWith(fontWeight: FontWeight.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
      ],
    );
  }
}

/// Resumen flotante de ingresos y salidas.
class _MovementsTotals extends StatelessWidget {
  const new({required this.income, required this.expense});

  final int income;
  final int expense;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.xs),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(TmRadius.full),
        border: Border.all(color: colors.borderSubtle),
        boxShadow: tm.shadows.sm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TotalItem(label: 'Ingresos', value: income.toCurrency(), color: colors.success),
          const SizedBox(width: TmSpacing.md),
          Container(width: 1, height: TmSpacing.lg, color: colors.divider),
          const SizedBox(width: TmSpacing.md),
          _TotalItem(label: 'Salidas', value: expense.toCurrency(), color: colors.error),
        ],
      ),
    );
  }
}

/// Total individual del resumen.
class _TotalItem extends StatelessWidget {
  const new({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary)),
        const SizedBox(width: TmSpacing.xxs),
        Text(value, style: tm.textTheme.bodySMMedium.copyWith(color: color)),
      ],
    );
  }
}

extension _CashMovementTypeLabel on CashMovementType {
  String get label => switch (this) {
    CashMovementType.income => 'Ingreso',
    CashMovementType.expense => 'Salida',
  };
}

extension _CashMovementMediumLabel on CashMovementMedium {
  String get label => switch (this) {
    CashMovementMedium.cash => 'Efectivo',
    CashMovementMedium.transfer => 'Transferencia',
  };
}
