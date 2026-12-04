import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/cash_closures/cash_closure_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/cash_closures/cash_closure_movements_table.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal con los movimientos de un cierre de caja.
class CashClosureMovementsDialog extends StatefulWidget {
  /// Crea el modal.
  const new({required this.detail, super.key});

  /// Detalle del cierre.
  final CashClosureDetailData detail;

  /// Abre el modal.
  static Future<void> show(BuildContext context, {required CashClosureDetailData detail}) {
    return TmDialog.showContent<void>(
      context,
      maxWidth: 980,
      barrierDismissible: false,
      content: CashClosureMovementsDialog(detail: detail),
    );
  }

  @override
  State<CashClosureMovementsDialog> createState() => _CashClosureMovementsDialogState();
}

class _CashClosureMovementsDialogState extends State<CashClosureMovementsDialog> {
  String _query = '';
  int _typeFilterId = 0;
  String? _expandedId;

  List<CashClosureMovementData> get _filteredMovements {
    final query = _query.trim().toLowerCase();
    return widget.detail.movements.where((movement) {
      final matchesQuery = query.isEmpty || movement.concept.toLowerCase().contains(query);
      final matchesType =
          _typeFilterId == 0 || (_typeFilterId == 1 && movement.isIncome) || (_typeFilterId == 2 && !movement.isIncome);
      return matchesQuery && matchesType;
    }).toList();
  }

  int get _incomeTotal =>
      widget.detail.movements.where((movement) => movement.isIncome).fold(0, (sum, movement) => sum + movement.amount);

  int get _outgoingTotal =>
      widget.detail.movements.where((movement) => !movement.isIncome).fold(0, (sum, movement) => sum + movement.amount);

  int get _netTotal => _incomeTotal - _outgoingTotal;

  void _close() {
    Navigator.of(context, rootNavigator: true).pop();
  }

  void _toggleMovement(String id) {
    setState(() {
      _expandedId = _expandedId == id ? null : id;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.85,
      child: ColoredBox(
        color: colors.background,
        child: Padding(
          padding: const EdgeInsets.all(TmSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _DialogHeader(detail: widget.detail, onClose: _close),
              const SizedBox(height: TmSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: _MovementSummaryCard(
                      label: 'Ingresos',
                      value: _incomeTotal.toCurrency(),
                      background: colors.successSubtle,
                      valueColor: colors.success,
                    ),
                  ),
                  const SizedBox(width: TmSpacing.md),
                  Expanded(
                    child: _MovementSummaryCard(
                      label: 'Salidas',
                      value: _outgoingTotal.toCurrency(),
                      background: colors.errorSubtle,
                      valueColor: colors.error,
                    ),
                  ),
                  const SizedBox(width: TmSpacing.md),
                  Expanded(
                    child: _MovementSummaryCard(
                      label: 'Neto',
                      value: '${_netTotal >= 0 ? '+' : '-'}${_netTotal.abs().toCurrency()}',
                      background: colors.primarySubtle,
                      valueColor: colors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: TmSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Buscar', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary)),
                        const SizedBox(height: TmSpacing.xxs),
                        TmSearchBar(
                          hint: 'Buscar por concepto...',
                          debounce: const Duration(milliseconds: 150),
                          onQueryChanged: (query) => setState(() => _query = query),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: TmSpacing.md),
                  SizedBox(
                    width: 200,
                    child: TmDropdown(
                      labelText: 'Tipo',
                      hint: 'Todos',
                      items: const [
                        TmSelectItem(id: 0, name: 'Todos'),
                        TmSelectItem(id: 1, name: 'Ingreso'),
                        TmSelectItem(id: 2, name: 'Salida'),
                      ],
                      value: _typeFilterId,
                      onChanged: (id) => setState(() => _typeFilterId = id ?? 0),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: TmSpacing.md),
              Expanded(
                child: CashClosureMovementsTable(
                  movements: _filteredMovements,
                  expandedId: _expandedId,
                  onToggle: _toggleMovement,
                ),
              ),
              const SizedBox(height: TmSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: TmButton(label: 'Cerrar', onPressed: _close),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DialogHeader extends StatelessWidget {
  const new({required this.detail, required this.onClose});

  final CashClosureDetailData detail;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Movimientos del cierre #${detail.number}',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                '${detail.responsible} · ${formatReportDate(detail.closedAt)} · '
                '${formatReportTime(detail.openedAt)} – ${formatReportTime(detail.closedAt)}',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        TmIconButton(icon: Icons.close, tooltip: 'Cerrar', onPressed: onClose),
      ],
    );
  }
}

class _MovementSummaryCard extends StatelessWidget {
  const new({required this.label, required this.value, required this.background, required this.valueColor});

  final String label;
  final String value;
  final Color background;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Container(
      padding: const EdgeInsets.all(TmSpacing.md),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(TmRadius.md)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary)),
          const SizedBox(height: TmSpacing.xxs),
          Text(
            value,
            style: tm.textTheme.subheadingLG.copyWith(fontWeight: TmFontWeights.bold, color: valueColor),
          ),
        ],
      ),
    );
  }
}
