import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pie del reporte de productos más vendidos.
class TopProductsFooter extends StatelessWidget {
  /// Crea el pie.
  const new({
    required this.showing,
    required this.total,
    required this.page,
    required this.totalPages,
    required this.pageSize,
    required this.onPageChanged,
    required this.onPageSizeChanged,
    super.key,
  });

  /// Resultados visibles.
  final int showing;

  /// Total de resultados.
  final int total;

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
    final currentPage = page < 1 ? 1 : (page > totalPages ? totalPages : page);

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: TmSpacing.md,
      runSpacing: TmSpacing.sm,
      children: [
        Text(
          'Mostrando $showing de $total resultados',
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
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
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TmIconButton(
                  icon: Icons.chevron_left,
                  tooltip: 'Anterior',
                  onPressed: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
                ),
                Container(
                  constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(TmRadius.sm)),
                  child: Text('$currentPage', style: tm.textTheme.bodySMMedium.copyWith(color: colors.onPrimary)),
                ),
                TmIconButton(
                  icon: Icons.chevron_right,
                  tooltip: 'Siguiente',
                  onPressed: currentPage < totalPages ? () => onPageChanged(currentPage + 1) : null,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
