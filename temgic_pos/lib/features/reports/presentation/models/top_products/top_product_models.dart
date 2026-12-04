/// Tipo de ítem del ranking de productos más vendidos.
enum TopProductType {
  /// Producto individual.
  product,

  /// Combo vendido como una sola unidad.
  combo,
}

/// Fila del reporte de productos más vendidos.
class TopProductData {
  /// Crea la fila.
  const new({
    required this.id,
    required this.name,
    required this.type,
    required this.quantitySold,
    required this.totalSold,
    this.categoryName,
  });

  /// Identificador del producto o combo.
  final String id;

  /// Nombre visible.
  final String name;

  /// Tipo de ítem.
  final TopProductType type;

  /// Categoría del producto (`null` en combos).
  final String? categoryName;

  /// Unidades vendidas.
  final int quantitySold;

  /// Total monetario vendido.
  final int totalSold;

  /// Si el ítem es un combo.
  bool get isCombo => type == TopProductType.combo;
}

/// Resumen del listado filtrado.
class TopProductsSummaryData {
  /// Crea el resumen.
  const new({required this.resultCount, required this.totalUnits});

  /// Cantidad de resultados.
  final int resultCount;

  /// Unidades vendidas acumuladas.
  final int totalUnits;
}
