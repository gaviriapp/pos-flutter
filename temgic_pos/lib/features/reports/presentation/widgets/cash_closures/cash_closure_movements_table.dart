import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/cash_closures/cash_closure_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_ui/temgic_ui.dart';

const double _trailingIconWidth = 24;

/// Tabla de movimientos con filas expandibles.
class CashClosureMovementsTable extends StatelessWidget {
  /// Crea la tabla.
  const new({required this.movements, required this.expandedId, required this.onToggle, super.key});

  /// Movimientos a listar.
  final List<CashClosureMovementData> movements;

  /// Id del movimiento expandido.
  final String? expandedId;

  /// Callback al expandir o contraer un movimiento.
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(TmRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
            color: colors.surfaceVariant,
            child: const _MovementRowLayout(
              cells: [
                _HeaderCell(label: 'Hora', flex: 1),
                _HeaderCell(label: 'Movimiento', flex: 2),
                _HeaderCell(label: 'Concepto', flex: 4),
                _HeaderCell(label: 'Registrado por', flex: 2),
                _HeaderCell(label: 'Valor', flex: 2, alignment: Alignment.centerRight),
                SizedBox(width: _trailingIconWidth),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  for (final movement in movements)
                    _MovementRow(
                      movement: movement,
                      expanded: expandedId == movement.id,
                      onToggle: () => onToggle(movement.id),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const new({required this.label, required this.flex, this.alignment = Alignment.centerLeft});

  final String label;
  final int flex;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Expanded(
      flex: flex,
      child: Align(
        alignment: alignment,
        child: Text(label, style: tm.textTheme.label.copyWith(color: tm.colors.textSecondary)),
      ),
    );
  }
}

class _MovementRowLayout extends StatelessWidget {
  const new({required this.cells});

  final List<Widget> cells;

  @override
  Widget build(BuildContext context) {
    return Row(children: cells);
  }
}

class _MovementRow extends StatelessWidget {
  const new({required this.movement, required this.expanded, required this.onToggle});

  final CashClosureMovementData movement;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final valueColor = movement.isIncome ? colors.success : colors.error;
    final valuePrefix = movement.isIncome ? '+' : '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: expanded ? colors.surfaceVariant : Colors.transparent,
          child: InkWell(
            onTap: movement.canExpand ? onToggle : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: colors.divider)),
              ),
              child: _MovementRowLayout(
                cells: [
                  Expanded(
                    child: Text(
                      formatReportTime(movement.time),
                      style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TmBadge(
                        label: movement.isIncome ? 'Ingreso' : 'Salida',
                        variant: movement.isIncome ? TmBadgeVariant.success : TmBadgeVariant.error,
                        style: TmBadgeStyle.soft,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Text(movement.concept, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      movement.registeredBy,
                      style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '$valuePrefix${movement.amount.toCurrency()}',
                        style: tm.textTheme.bodySMMedium.copyWith(color: valueColor),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: _trailingIconWidth,
                    child: movement.canExpand
                        ? Icon(
                            expanded ? Icons.expand_less : Icons.expand_more,
                            size: TmSizes.iconSm,
                            color: colors.textSecondary,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 160),
          alignment: Alignment.topCenter,
          child: expanded && movement.observation != null
              ? _Observation(
                  observation: movement.observation!,
                  background: movement.isIncome ? colors.primarySubtle : colors.errorSubtle,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _Observation extends StatelessWidget {
  const new({required this.observation, required this.background});

  final String observation;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      color: background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Observación',
            style: tm.textTheme.label.copyWith(fontWeight: TmFontWeights.bold, color: colors.textSecondary),
          ),
          const SizedBox(height: TmSpacing.xxs),
          Text(observation, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
        ],
      ),
    );
  }
}
