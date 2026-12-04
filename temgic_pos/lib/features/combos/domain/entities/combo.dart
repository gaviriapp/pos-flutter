/// Combo vendible del menú.
class Combo {
  /// Crea el [Combo].
  const new({required this.id, required this.name, required this.price, required this.items, this.active = true})
    : assert(price >= 0, 'El precio no puede ser negativo.');

  /// Identificador único.
  final String id;

  /// Nombre visible.
  final String name;

  /// Precio de venta en unidad mínima de la moneda.
  final int price;

  /// Productos que componen el combo.
  final List<ComboItem> items;

  /// Si el combo está activo.
  final bool active;

  /// Crea una copia con los valores indicados reemplazados.
  Combo copyWith({String? name, int? price, List<ComboItem>? items, bool? active}) {
    return Combo(
      id: id,
      name: name ?? this.name,
      price: price ?? this.price,
      items: items ?? this.items,
      active: active ?? this.active,
    );
  }
}

/// Producto incluido dentro de un combo, con su cantidad.
class ComboItem {
  /// Crea el [ComboItem].
  const new({required this.productId, required this.quantity})
    : assert(quantity > 0, 'La cantidad debe ser mayor a cero.');

  /// Identificador del producto del catálogo.
  final String productId;

  /// Cantidad de unidades del producto.
  final int quantity;

  /// Crea una copia con la cantidad indicada.
  ComboItem copyWith({int? quantity}) {
    return ComboItem(productId: productId, quantity: quantity ?? this.quantity);
  }
}
