import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Barra de filtros del reporte de productos más vendidos.
class TopProductsFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({
    required this.searchResetToken,
    required this.categoryFilterId,
    required this.typeFilterId,
    required this.sortId,
    required this.categories,
    required this.onQueryChanged,
    required this.onCategoryChanged,
    required this.onTypeChanged,
    required this.onSortChanged,
    required this.onClear,
    super.key,
  });

  /// Token para reiniciar el buscador.
  final int searchResetToken;

  /// Categoría seleccionada.
  final int categoryFilterId;

  /// Tipo seleccionado.
  final int typeFilterId;

  /// Ordenamiento seleccionado.
  final int sortId;

  /// Categorías disponibles.
  final List<String> categories;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar la categoría.
  final ValueChanged<int?> onCategoryChanged;

  /// Callback al cambiar el tipo.
  final ValueChanged<int?> onTypeChanged;

  /// Callback al cambiar el ordenamiento.
  final ValueChanged<int?> onSortChanged;

  /// Callback para limpiar los filtros.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Buscar', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary)),
                const SizedBox(height: TmSpacing.xxs),
                TmSearchBar(
                  key: ValueKey('top-products-search-$searchResetToken'),
                  hint: 'Nombre del producto o combo...',
                  debounce: const Duration(milliseconds: 150),
                  onQueryChanged: onQueryChanged,
                ),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TmDropdown(
                    labelText: 'Categoría',
                    hint: 'Todas',
                    items: [
                      const TmSelectItem(id: 0, name: 'Todas'),
                      for (var index = 0; index < categories.length; index++)
                        TmSelectItem(id: index + 1, name: categories[index]),
                    ],
                    value: categoryFilterId,
                    onChanged: onCategoryChanged,
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmDropdown(
                    labelText: 'Tipo',
                    hint: 'Todos',
                    items: const [
                      TmSelectItem(id: 0, name: 'Todos'),
                      TmSelectItem(id: 1, name: 'Productos'),
                      TmSelectItem(id: 2, name: 'Combos'),
                    ],
                    value: typeFilterId,
                    onChanged: onTypeChanged,
                  ),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmDropdown(
                    labelText: 'Ordenar por',
                    hint: 'Cantidad vendida',
                    items: const [
                      TmSelectItem(id: 1, name: 'Cantidad vendida'),
                      TmSelectItem(id: 2, name: 'Total vendido'),
                      TmSelectItem(id: 3, name: 'Nombre'),
                    ],
                    value: sortId,
                    onChanged: onSortChanged,
                  ),
                ),
                const SizedBox(width: TmSpacing.sm),
                Padding(
                  padding: const EdgeInsets.only(top: TmSpacing.lg),
                  child: TextButton(
                    onPressed: onClear,
                    style: TextButton.styleFrom(
                      foregroundColor: colors.primary,
                      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text('Limpiar filtros', style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
