/// Parámetros capturados en el formulario de categoría.
class CategoryParams {
  /// Crea los params.
  const new({required this.name, required this.active});

  /// Nombre de la categoría.
  final String name;

  /// Si la categoría está activa.
  final bool active;
}
