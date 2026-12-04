import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/combos/presentation/forms/combo_form_controller.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla de productos que ya forman parte del combo.
class ComboProductsTable extends StatelessWidget {
  /// Crea la tabla.
  const new({
    required this.items,
    required this.productsById,
    required this.categoryNames,
    required this.onQuantityChanged,
    required this.onRemove,
    super.key,
  });

  /// Grupos de cada producto incluido.
  final List<FormGroup> items;

  /// Productos por id.
  final Map<String, Product> productsById;

  /// Nombres de categorías por id.
  final Map<String, String> categoryNames;

  /// Callback al cambiar la cantidad.
  final void Function(String productId, int quantity) onQuantityChanged;

  /// Callback al eliminar un producto.
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const TmEmptyState(
        icon: Icons.lunch_dining_outlined,
        title: 'Sin productos',
        description: 'Agrega al menos un producto para armar el combo.',
      );
    }

    final rows = [
      for (final item in items)
        TmTableRow(
          cells: [
            _SelectedProduct(product: _productFor(item), categoryName: _categoryNameFor(item)),
            _QuantityControl(
              quantity: _quantityFor(item),
              onChanged: (quantity) => onQuantityChanged(_productIdFor(item), quantity),
            ),
            _RemoveButton(onPressed: () => onRemove(_productIdFor(item))),
          ],
        ),
    ];

    return TmTable(
      columns: const [
        TmTableColumn(label: 'Producto', flex: 5),
        TmTableColumn(label: 'Cantidad', flex: 2, alignment: Alignment.center),
        TmTableColumn(label: '', alignment: Alignment.center),
      ],
      rows: rows,
    );
  }

  String _productIdFor(FormGroup item) => item.control(ComboFormController.productIdControl).value as String? ?? '';

  int _quantityFor(FormGroup item) => item.control(ComboFormController.quantityControl).value as int? ?? 1;

  Product? _productFor(FormGroup item) => productsById[_productIdFor(item)];

  String _categoryNameFor(FormGroup item) {
    final product = _productFor(item);
    return product == null ? 'Sin categoría' : categoryNames[product.categoryId] ?? 'Sin categoría';
  }
}

/// Producto seleccionado, con su categoría.
class _SelectedProduct extends StatelessWidget {
  const new({required this.product, required this.categoryName});

  final Product? product;
  final String categoryName;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          product?.name ?? 'Producto no disponible',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
        ),
        Text(categoryName, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
      ],
    );
  }
}

/// Selector de cantidad del producto incluido.
class _QuantityControl extends StatelessWidget {
  const new({required this.quantity, required this.onChanged});

  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return TmQuantitySelector(
      value: quantity,
      min: 1,
      max: 99,
      variant: TmQuantitySelectorVariant.pill,
      onChanged: (value) => onChanged(value.toInt()),
    );
  }
}

/// Botón para quitar un producto del combo.
class _RemoveButton extends StatelessWidget {
  const new({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return IconButton(
      icon: Icon(Icons.delete_outline, color: colors.error),
      tooltip: 'Eliminar',
      onPressed: onPressed,
    );
  }
}
