import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_pos/features/sales/data/mock_products.dart';
import 'package:temgic_pos/features/sales/presentation/widgets/menu_product_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Grid de productos de Vender (2 columnas).
///
/// Es **controlado**: recibe la cantidad por producto ([quantities]) y notifica
/// cada cambio con [onQuantityChanged].
class ProductGrid extends StatelessWidget {
  /// Crea el [ProductGrid].
  const new({required this.products, required this.quantities, required this.onQuantityChanged, super.key});

  /// Productos a mostrar (ya filtrados por categoría o búsqueda).
  final List<MockProduct> products;

  /// Cantidad seleccionada por id de producto (0 o ausente = no seleccionado).
  final Map<String, int> quantities;

  /// Callback al cambiar la cantidad de un producto.
  final void Function(String id, int quantity) onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(
        child: TmEmptyState(
          icon: Icons.search_off,
          title: 'Sin productos',
          description: 'No encontramos productos con ese criterio.',
        ),
      );
    }

    final rows = (products.length / 2).ceil();

    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: rows,
      separatorBuilder: (context, index) => const SizedBox(height: TmSpacing.md),
      itemBuilder: (context, index) {
        final firstIndex = index * 2;
        final secondIndex = firstIndex + 1;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _ProductGridCard(
                product: products[firstIndex],
                quantities: quantities,
                onQuantityChanged: onQuantityChanged,
              ),
            ),
            const SizedBox(width: TmSpacing.md),
            Expanded(
              child: secondIndex < products.length
                  ? _ProductGridCard(
                      product: products[secondIndex],
                      quantities: quantities,
                      onQuantityChanged: onQuantityChanged,
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

/// Card de producto del grid (variante menú, controlada).
class _ProductGridCard extends StatelessWidget {
  const new({required this.product, required this.quantities, required this.onQuantityChanged});

  final MockProduct product;
  final Map<String, int> quantities;
  final void Function(String id, int quantity) onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    return MenuProductCard(
      title: product.name,
      unitPrice: product.price,
      quantity: quantities[product.id] ?? 0,
      formatPrice: (value) => value.toCurrency(),
      backgroundColor: AppTheme.menuCardBackground,
      activeColor: AppTheme.menuCardActive,
      onQuantityChanged: (quantity) => onQuantityChanged(product.id, quantity.toInt()),
    );
  }
}
