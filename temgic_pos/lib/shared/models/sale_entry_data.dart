/// Datos de entrada al abrir una venta desde una mesa.
class SaleEntryData {
  /// Crea el [SaleEntryData].
  const new({required this.tableNumber, this.quantities = const {}});

  /// Número de la mesa que se abre.
  final int tableNumber;

  /// Productos de la cuenta en curso, por id de producto y cantidad.
  final Map<String, int> quantities;
}
