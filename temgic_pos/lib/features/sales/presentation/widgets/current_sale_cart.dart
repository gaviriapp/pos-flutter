import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_pos/features/sales/data/mock_products.dart';
import 'package:temgic_pos/features/sales/presentation/widgets/menu_product_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Carrito de la venta actual (panel derecho de Vender).
///
/// Muestra solo los productos con cantidad mayor a 0, en el orden del menú, y
/// está sincronizado con el grid: comparte [quantities] y [onQuantityChanged]
/// con `ProductGrid`, así que agregar o quitar cantidades en cualquiera de los
/// dos se refleja en el otro.
class CurrentSaleCart extends StatelessWidget {
  /// Crea el [CurrentSaleCart].
  const new({required this.quantities, required this.onQuantityChanged, super.key});

  /// Cantidad seleccionada por id de producto (0 o ausente = no seleccionado).
  final Map<String, int> quantities;

  /// Callback al cambiar la cantidad de un producto.
  final void Function(String id, int quantity) onQuantityChanged;

  /// Ancho aproximado de la zona de acciones de la card (2 botones `small`).
  static const double _actionsWidth = TmSpacing.xs * 2 + TmSizes.controlSm + TmSpacing.xxs + TmSizes.controlSm;

  List<MockProduct> get _selectedProducts => [
    for (final product in mockProducts)
      if ((quantities[product.id] ?? 0) > 0) product,
  ];

  @override
  Widget build(BuildContext context) {
    final selected = _selectedProducts;

    if (selected.isEmpty) {
      return const Center(
        child: TmEmptyState(
          icon: Icons.shopping_cart_outlined,
          title: 'Venta vacía',
          description: 'Selecciona productos del menú y aparecerán aquí.',
        ),
      );
    }

    final tm = TmTheme.of(context);
    final headerStyle = tm.textTheme.label.copyWith(color: tm.colors.textSecondary);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: TmSpacing.sm),
          child: Row(
            children: [
              Expanded(child: Text('Producto', style: headerStyle)),
              Expanded(
                child: Text('Cantidad', style: headerStyle, textAlign: TextAlign.center),
              ),
              Expanded(
                child: Text('Precio', style: headerStyle, textAlign: TextAlign.center),
              ),
              const SizedBox(width: _actionsWidth),
            ],
          ),
        ),
        const SizedBox(height: TmSpacing.sm),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: selected.length,
            separatorBuilder: (context, index) => const SizedBox(height: TmSpacing.sm),
            itemBuilder: (context, index) {
              final product = selected[index];

              return _CartItemCard(
                product: product,
                quantity: quantities[product.id] ?? 0,
                onQuantityChanged: onQuantityChanged,
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Card de un producto seleccionado en el carrito.
class _CartItemCard extends StatelessWidget {
  const new({required this.product, required this.quantity, required this.onQuantityChanged});

  final MockProduct product;
  final int quantity;
  final void Function(String id, int quantity) onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    return MenuProductCard(
      variant: MenuProductCardVariant.cart,
      title: product.name,
      unitPrice: product.price,
      quantity: quantity,
      formatPrice: (value) => value.toCurrency(),
      activeColor: AppTheme.menuCardActive,
      onQuantityChanged: (value) => onQuantityChanged(product.id, value.toInt()),
      actions: [
        TmIconButton(icon: Icons.takeout_dining, size: TmButtonSize.small, tooltip: 'Para llevar', onPressed: () {}),
        TmIconButton(icon: Icons.more_horiz, size: TmButtonSize.small, tooltip: 'Opciones', onPressed: () {}),
      ],
    );
  }
}
