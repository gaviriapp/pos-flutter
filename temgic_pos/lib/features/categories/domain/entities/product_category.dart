/// Categoría del catálogo.
class ProductCategory {
  /// Crea la [ProductCategory].
  const new({required this.id, required this.name, this.active = true});

  /// Identificador único.
  final String id;

  /// Nombre visible.
  final String name;

  /// Si la categoría está activa.
  final bool active;

  /// Crea una copia con los valores indicados reemplazados.
  ProductCategory copyWith({String? name, bool? active}) {
    return ProductCategory(id: id, name: name ?? this.name, active: active ?? this.active);
  }
}
