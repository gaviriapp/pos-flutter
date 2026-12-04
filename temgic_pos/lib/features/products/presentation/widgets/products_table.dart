import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla paginada de productos del catálogo.
class ProductsTable extends StatelessWidget {
  /// Crea el [ProductsTable].
  const new({
    required this.products,
    required this.categoryNames,
    required this.page,
    required this.totalPages,
    required this.onPageChanged,
    required this.onEditProduct,
    super.key,
  });

  /// Productos de la página actual.
  final List<Product> products;

  /// Nombres de categorías por id.
  final Map<String, String> categoryNames;

  /// Página actual.
  final int page;

  /// Total de páginas.
  final int totalPages;

  /// Callback al cambiar de página.
  final ValueChanged<int> onPageChanged;

  /// Callback al editar un producto.
  final ValueChanged<String> onEditProduct;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(
        child: TmEmptyState(
          icon: Icons.inventory_2_outlined,
          title: 'Sin productos',
          description: 'No encontramos productos con esos filtros.',
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: TmTable(
              columns: const [
                TmTableColumn(label: 'Producto', flex: 4),
                TmTableColumn(label: 'Categoría', flex: 3),
                TmTableColumn(label: 'Precio', flex: 2, alignment: Alignment.centerRight),
                TmTableColumn(label: 'Estado', flex: 2, alignment: Alignment.center),
                TmTableColumn(label: 'Editar', flex: 2, alignment: Alignment.center),
              ],
              striped: true,
              rows: [
                for (final product in products)
                  TmTableRow(
                    cells: [
                      _ProductName(name: product.name),
                      _CategoryName(name: categoryNames[product.categoryId] ?? 'Sin categoría'),
                      _ProductPrice(price: product.price),
                      _ProductStatus(active: product.active),
                      TmButton(label: 'Editar', size: TmButtonSize.small, onPressed: () => onEditProduct(product.id)),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: TmSpacing.md),
        Center(
          child: TmPagination(page: page, totalPages: totalPages, onPageChanged: onPageChanged),
        ),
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

/// Categoría del producto en la tabla.
class _CategoryName extends StatelessWidget {
  const new({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(
      name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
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
