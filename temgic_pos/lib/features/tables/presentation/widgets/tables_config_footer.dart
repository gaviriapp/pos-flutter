import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pie del listado de mesas.
class TablesConfigFooter extends StatelessWidget {
  /// Crea el pie.
  const new({
    required this.from,
    required this.to,
    required this.total,
    required this.page,
    required this.totalPages,
    required this.pageSize,
    required this.onPageChanged,
    required this.onPageSizeChanged,
    super.key,
  });

  /// Primer resultado visible.
  final int from;

  /// Último resultado visible.
  final int to;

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
    final showingLabel = total == 0 ? 'Mostrando 0 de 0 mesas' : 'Mostrando $from-$to de $total mesas';

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: TmSpacing.md,
      runSpacing: TmSpacing.sm,
      children: [
        Text(
          'Las mesas desactivadas no aparecen al tomar pedidos.',
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(showingLabel, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
            const SizedBox(width: TmSpacing.md),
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
            TmPagination(page: page, totalPages: totalPages, solidSelected: true, onPageChanged: onPageChanged),
          ],
        ),
      ],
    );
  }
}
