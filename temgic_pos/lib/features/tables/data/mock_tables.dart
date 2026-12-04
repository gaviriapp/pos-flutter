/// Estado de una mesa.
enum TableStatus {
  /// Mesa disponible.
  free,

  /// Mesa con consumo abierto.
  occupied,
}

/// Mesa de ejemplo para la sección Mesas (datos mock, sin lógica).
class MockTable {
  /// Crea el [MockTable].
  const new({required this.number, required this.status, this.consumption = 0, this.quantities = const {}});

  /// Número de la mesa.
  final int number;

  /// Estado actual.
  final TableStatus status;

  /// Consumo acumulado en la mesa (unidad mínima de la moneda).
  final int consumption;

  /// Productos de la cuenta mock, por id de producto y cantidad.
  ///
  /// Los ids corresponden a los productos mock de ventas.
  final Map<String, int> quantities;
}

/// Lista de mesas mock para la sección Mesas.
const mockTables = <MockTable>[
  MockTable(number: 1, status: TableStatus.free),
  MockTable(number: 2, status: TableStatus.occupied, consumption: 42000, quantities: {'p1': 1, 'p2': 1}),
  MockTable(number: 3, status: TableStatus.free),
  MockTable(number: 4, status: TableStatus.occupied, consumption: 19000, quantities: {'p4': 1}),
  MockTable(
    number: 5,
    status: TableStatus.occupied,
    consumption: 73000,
    quantities: {'p1': 1, 'p2': 1, 'p4': 1, 'p8': 1},
  ),
  MockTable(number: 6, status: TableStatus.free),
  MockTable(number: 7, status: TableStatus.occupied, consumption: 96000, quantities: {'p1': 2, 'p2': 2, 'p8': 1}),
  MockTable(number: 8, status: TableStatus.free),
  MockTable(number: 9, status: TableStatus.free),
  MockTable(number: 10, status: TableStatus.occupied, consumption: 31000, quantities: {'p2': 1, 'p7': 1}),
  MockTable(number: 11, status: TableStatus.occupied, consumption: 54000, quantities: {'p1': 1, 'p2': 1, 'p8': 1}),
  MockTable(number: 12, status: TableStatus.free),
];
