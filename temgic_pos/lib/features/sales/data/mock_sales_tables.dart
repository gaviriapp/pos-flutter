/// Mesa de ejemplo para la selección de mesa en Vender.
///
/// Mock temporal de la feature de ventas para no importar datos de `tables`.
/// Cuando exista el contrato real de mesas, se reemplaza por ese caso de uso.
class MockSalesTable {
  /// Crea el [MockSalesTable].
  const new({required this.number, this.enabled = true});

  /// Número de la mesa.
  final int number;

  /// Si la mesa se puede seleccionar.
  final bool enabled;
}

/// Mesas mock para el selector de "En el local".
///
/// Las mesas ocupadas en la sección Mesas se muestran deshabilitadas.
const mockSalesTables = <MockSalesTable>[
  MockSalesTable(number: 1),
  MockSalesTable(number: 2, enabled: false),
  MockSalesTable(number: 3),
  MockSalesTable(number: 4, enabled: false),
  MockSalesTable(number: 5, enabled: false),
  MockSalesTable(number: 6),
  MockSalesTable(number: 7, enabled: false),
  MockSalesTable(number: 8),
  MockSalesTable(number: 9),
  MockSalesTable(number: 10, enabled: false),
  MockSalesTable(number: 11, enabled: false),
  MockSalesTable(number: 12),
];
