import 'package:flutter/material.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/categories/presentation/widgets/category_card.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel izquierdo con búsqueda y listado de categorías.
class CategoriesPanel extends StatelessWidget {
  /// Crea el [CategoriesPanel].
  const new({
    required this.categories,
    required this.selectedCategoryId,
    required this.allSelected,
    required this.allProductCount,
    required this.productCountFor,
    required this.onSelectCategory,
    required this.onSelectAll,
    required this.onQueryChanged,
    super.key,
  });

  /// Categorías a listar (ya filtradas).
  final List<ProductCategory> categories;

  /// Id de la categoría seleccionada.
  final String? selectedCategoryId;

  /// Si está seleccionada la opción "Todas".
  final bool allSelected;

  /// Total de productos de todas las categorías.
  final int allProductCount;

  /// Cantidad de productos por categoría.
  final int Function(String categoryId) productCountFor;

  /// Callback al seleccionar una categoría.
  final ValueChanged<String> onSelectCategory;

  /// Callback al seleccionar "Todas".
  final VoidCallback onSelectAll;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  @override
  Widget build(BuildContext context) {
    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TmSearchBar(
            hint: 'Buscar categorías...',
            debounce: const Duration(milliseconds: 150),
            onQueryChanged: onQueryChanged,
          ),
          const SizedBox(height: TmSpacing.md),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                CategoryCard(
                  category: const ProductCategory(id: '__all__', name: 'Todas'),
                  productCount: allProductCount,
                  selected: allSelected,
                  onTap: onSelectAll,
                  showStatus: false,
                ),
                const SizedBox(height: TmSpacing.sm),
                if (categories.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: TmSpacing.lg),
                    child: TmEmptyState(
                      icon: Icons.category_outlined,
                      title: 'Sin categorías',
                      description: 'No encontramos categorías con ese criterio.',
                    ),
                  )
                else
                  for (var index = 0; index < categories.length; index++) ...[
                    CategoryCard(
                      category: categories[index],
                      productCount: productCountFor(categories[index].id),
                      selected: !allSelected && categories[index].id == selectedCategoryId,
                      onTap: () => onSelectCategory(categories[index].id),
                    ),
                    if (index < categories.length - 1) const SizedBox(height: TmSpacing.sm),
                  ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
