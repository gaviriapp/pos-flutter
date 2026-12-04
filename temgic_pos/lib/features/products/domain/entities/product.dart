/// Producto del catálogo.
class Product {
  /// Crea el [Product].
  const new({
    required this.id,
    required this.name,
    required this.price,
    required this.categoryId,
    this.description = '',
    this.active = true,
  });

  /// Identificador único.
  final String id;

  /// Nombre visible.
  final String name;

  /// Precio en unidad mínima de la moneda.
  final int price;

  /// Categoría a la que pertenece.
  final String categoryId;

  /// Descripción o ingredientes.
  final String description;

  /// Si el producto está activo.
  final bool active;

  /// Crea una copia con los valores indicados reemplazados.
  Product copyWith({String? name, int? price, String? categoryId, String? description, bool? active}) {
    return Product(
      id: id,
      name: name ?? this.name,
      price: price ?? this.price,
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
      active: active ?? this.active,
    );
  }
}
