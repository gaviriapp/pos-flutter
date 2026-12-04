import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel derecho con los productos de la categoría seleccionada.
class CategoryProductsPanel extends StatelessWidget {
  /// Crea el [CategoryProductsPanel].
  const new({
    required this.isAllCategories,
    required this.category,
    required this.products,
    required this.productCount,
    required this.onQueryChanged,
    required this.onEditCategory,
    required this.onAddProduct,
    super.key,
  });

  /// Si se está mostrando el consolidado de todas las categorías.
  final bool isAllCategories;

  /// Categoría seleccionada.
  final ProductCategory? category;

  /// Productos filtrados de la categoría.
  final List<Product> products;

  /// Cantidad total de productos de la categoría.
  final int productCount;

  /// Callback al cambiar la búsqueda de productos.
  final ValueChanged<String> onQueryChanged;

  /// Callback para editar la categoría seleccionada.
  final VoidCallback? onEditCategory;

  /// Callback para agregar un producto.
  final VoidCallback onAddProduct;

  @override
  Widget build(BuildContext context) {
    final selectedCategory = category;
    final showingAll = isAllCategories;

    return ContentPanel(
      child: !showingAll && selectedCategory == null
          ? const Center(
              child: TmEmptyState(
                icon: Icons.category_outlined,
                title: 'Selecciona una categoría',
                description: 'Elige una categoría para consultar sus productos.',
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ProductsHeader(
                  title: showingAll ? 'Todas las categorías' : selectedCategory!.name,
                  active: showingAll ? null : selectedCategory!.active,
                  productCount: productCount,
                  onEditCategory: showingAll ? null : onEditCategory,
                ),
                const SizedBox(height: TmSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: TmSearchBar(
                        hint: 'Buscar productos...',
                        debounce: const Duration(milliseconds: 150),
                        onQueryChanged: onQueryChanged,
                      ),
                    ),
                    const SizedBox(width: TmSpacing.md),
                    TmButton(
                      label: 'Agregar producto',
                      variant: TmButtonVariant.outlined,
                      prefixIcon: const Icon(Icons.add),
                      onPressed: onAddProduct,
                    ),
                  ],
                ),
                const SizedBox(height: TmSpacing.md),
                Expanded(
                  child: products.isEmpty
                      ? const Center(
                          child: TmEmptyState(
                            icon: Icons.inventory_2_outlined,
                            title: 'Sin productos',
                            description: 'No encontramos productos con ese criterio.',
                          ),
                        )
                      : SingleChildScrollView(
                          child: TmTable(
                            columns: const [
                              TmTableColumn(label: 'Producto', flex: 4),
                              TmTableColumn(label: 'Precio', flex: 2, alignment: Alignment.centerRight),
                              TmTableColumn(label: 'Estado', flex: 2, alignment: Alignment.center),
                            ],
                            striped: true,
                            rows: [
                              for (final product in products)
                                TmTableRow(
                                  cells: [
                                    _ProductName(name: product.name),
                                    _ProductPrice(price: product.price),
                                    _ProductStatus(active: product.active),
                                  ],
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

/// Cabecera del panel de productos.
class _ProductsHeader extends StatelessWidget {
  const new({required this.title, required this.active, required this.productCount, required this.onEditCategory});

  final String title;
  final bool? active;
  final int productCount;
  final VoidCallback? onEditCategory;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final productLabel = productCount == 1 ? '1 producto' : '$productCount productos';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Row(
                children: [
                  if (active != null) ...[
                    TmBadge(
                      label: active! ? 'Activa' : 'Inactiva',
                      variant: active! ? TmBadgeVariant.success : TmBadgeVariant.neutral,
                      style: TmBadgeStyle.soft,
                    ),
                    const SizedBox(width: TmSpacing.xs),
                  ],
                  Text(productLabel, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
                ],
              ),
            ],
          ),
        ),
        if (onEditCategory != null) ...[
          const SizedBox(width: TmSpacing.md),
          TmButton(
            label: 'Editar categoría',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            prefixIcon: const Icon(Icons.edit_outlined),
            onPressed: onEditCategory,
          ),
        ],
      ],
    );
  }
}

/// Nombre del producto en la tabla.
class _ProductName extends StatelessWidget {
  const new({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(
      name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.textPrimary),
    );
  }
}

/// Precio del producto en la tabla.
class _ProductPrice extends StatelessWidget {
  const new({required this.price});

  final int price;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(price.toCurrency(), style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.textPrimary));
  }
}

/// Estado del producto en la tabla.
class _ProductStatus extends StatelessWidget {
  const new({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return TmBadge(
      label: active ? 'Activo' : 'Inactivo',
      variant: active ? TmBadgeVariant.success : TmBadgeVariant.neutral,
      style: TmBadgeStyle.soft,
    );
  }
}
