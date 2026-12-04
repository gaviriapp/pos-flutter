import 'package:flutter/material.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Filtros de búsqueda y selección para la tabla de productos.
class ProductFilters extends StatelessWidget {
  /// Crea el [ProductFilters].
  const new({
    required this.categories,
    required this.selectedCategoryFilterId,
    required this.selectedStatusFilterId,
    required this.onSearchChanged,
    required this.onCategoryChanged,
    required this.onStatusChanged,
    super.key,
  });

  /// Categorías disponibles.
  final List<ProductCategory> categories;

  /// Filtro de categoría seleccionado. `0` significa todas.
  final int selectedCategoryFilterId;

  /// Filtro de estado seleccionado. `0` todos, `1` activos, `2` inactivos.
  final int selectedStatusFilterId;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onSearchChanged;

  /// Callback al cambiar la categoría.
  final ValueChanged<int?> onCategoryChanged;

  /// Callback al cambiar el estado.
  final ValueChanged<int?> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TmSearchBar(
            hint: 'Buscar producto...',
            debounce: const Duration(milliseconds: 150),
            onQueryChanged: onSearchChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        SizedBox(
          width: 220,
          child: TmDropdown(
            hint: 'Categoría',
            items: [
              const TmSelectItem(id: 0, name: 'Todas las categorías'),
              for (var index = 0; index < categories.length; index++)
                TmSelectItem(id: index + 1, name: categories[index].name),
            ],
            value: selectedCategoryFilterId,
            onChanged: onCategoryChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        SizedBox(
          width: 180,
          child: TmDropdown(
            hint: 'Estado',
            items: const [
              TmSelectItem(id: 0, name: 'Todos'),
              TmSelectItem(id: 1, name: 'Activos'),
              TmSelectItem(id: 2, name: 'Inactivos'),
            ],
            value: selectedStatusFilterId,
            onChanged: onStatusChanged,
          ),
        ),
      ],
    );
  }
}
