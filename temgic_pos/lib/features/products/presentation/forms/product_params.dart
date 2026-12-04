/// Parámetros capturados en el formulario de producto.
class ProductParams {
  /// Crea los params.
  const new({
    required this.name,
    required this.categoryId,
    required this.price,
    required this.description,
    required this.active,
  });

  /// Nombre del producto.
  final String name;

  /// Categoría seleccionada.
  final String categoryId;

  /// Precio en unidad mínima de la moneda.
  final int price;

  /// Descripción o ingredientes.
  final String description;

  /// Si el producto está activo.
  final bool active;
}
