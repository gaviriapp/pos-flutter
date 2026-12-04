import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/cash_closures/cash_closure_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla paginada de cierres de caja.
class CashClosuresTable extends StatelessWidget {
  /// Crea la tabla.
  const new({
    required this.closures,
    required this.selectedClosure,
    required this.onSelectClosure,
    required this.totalCount,
    required this.page,
    required this.totalPages,
    required this.pageSize,
    required this.onPageChanged,
    required this.onPageSizeChanged,
    super.key,
  });

  /// Cierres de la página actual.
  final List<CashClosureData> closures;

  /// Cierre seleccionado.
  final CashClosureData? selectedClosure;

  /// Callback al seleccionar un cierre.
  final ValueChanged<CashClosureData> onSelectClosure;

  /// Total de cierres filtrados.
  final int totalCount;

  /// Página actual.
  final int page;

  /// Total de páginas.
  final int totalPages;

  /// Filas por página.
  final int pageSize;

  /// Callback al cambiar de página.
  final ValueChanged<int> onPageChanged;

  /// Callback al cambiar el tamaño de página.
  final ValueChanged<int?> onPageSizeChanged;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final selectedIndex = closures.indexWhere((closure) => closure.number == selectedClosure?.number);

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: TmTable(
                columns: const [
                  TmTableColumn(label: 'Cierre', flex: 2),
                  TmTableColumn(label: 'Fecha de cierre', flex: 3),
                  TmTableColumn(label: 'Responsable', flex: 3),
                  TmTableColumn(label: 'Total vendido', flex: 2, alignment: Alignment.centerRight),
                  TmTableColumn(label: 'Diferencia', flex: 2, alignment: Alignment.centerRight),
                  TmTableColumn(label: '', flex: 2),
                ],
                selectedRowIndex: selectedIndex >= 0 ? selectedIndex : null,
                selectedRowBorderColor: colors.primary,
                onRowTap: (index) => onSelectClosure(closures[index]),
                rows: [
                  for (final closure in closures)
                    TmTableRow(
                      cells: [
                        Text(
                          '#${closure.number}',
                          style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                        ),
                        Text(
                          formatReportDate(closure.closedAt),
                          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                        ),
                        Text(closure.responsible, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
                        Text(
                          closure.totalSold.toCurrency(),
                          style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary),
                        ),
                        _DifferenceCell(closure: closure),
                        _ResultBadge(closure: closure),
                      ],
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: TmSpacing.md),
          _CashClosuresFooter(
            showing: closures.length,
            total: totalCount,
            page: page,
            totalPages: totalPages,
            pageSize: pageSize,
            onPageChanged: onPageChanged,
            onPageSizeChanged: onPageSizeChanged,
          ),
        ],
      ),
    );
  }
}

class _DifferenceCell extends StatelessWidget {
  const new({required this.closure});

  final CashClosureData closure;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return switch (closure.differenceType) {
      CashClosureDifferenceType.exact => Text(r'$0', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
      CashClosureDifferenceType.short => Text(
        '-${closure.difference.toCurrency()}',
        style: tm.textTheme.label.copyWith(color: colors.error),
      ),
      CashClosureDifferenceType.over => Text(
        '+${closure.difference.toCurrency()}',
        style: tm.textTheme.label.copyWith(color: colors.warning),
      ),
    };
  }
}

class _ResultBadge extends StatelessWidget {
  const new({required this.closure});

  final CashClosureData closure;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: TmSpacing.xs),
      child: switch (closure.differenceType) {
        CashClosureDifferenceType.exact => const TmBadge(
          label: 'Exacto',
          variant: TmBadgeVariant.success,
          style: TmBadgeStyle.soft,
        ),
        CashClosureDifferenceType.short => const TmBadge(
          label: 'Faltante',
          variant: TmBadgeVariant.error,
          style: TmBadgeStyle.soft,
        ),
        CashClosureDifferenceType.over => const TmBadge(
          label: 'Sobrante',
          variant: TmBadgeVariant.warning,
          style: TmBadgeStyle.soft,
        ),
      },
    );
  }
}

class _CashClosuresFooter extends StatelessWidget {
  const new({
    required this.showing,
    required this.total,
    required this.page,
    required this.totalPages,
    required this.pageSize,
    required this.onPageChanged,
    required this.onPageSizeChanged,
  });

  final int showing;
  final int total;
  final int page;
  final int totalPages;
  final int pageSize;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<int?> onPageSizeChanged;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: TmSpacing.md,
      runSpacing: TmSpacing.sm,
      children: [
        Text('Mostrando $showing de $total cierres', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 200,
              child: TmDropdown(
                items: const [
                  TmSelectItem(id: 10, name: '10 por página'),
                  TmSelectItem(id: 20, name: '20 por página'),
                  TmSelectItem(id: 50, name: '50 por página'),
                ],
                value: pageSize,
                onChanged: onPageSizeChanged,
              ),
            ),
            const SizedBox(width: TmSpacing.md),
            TmPagination(page: page, totalPages: totalPages, onPageChanged: onPageChanged),
          ],
        ),
      ],
    );
  }
}
