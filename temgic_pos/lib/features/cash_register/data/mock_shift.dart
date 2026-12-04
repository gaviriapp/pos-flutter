/// Tipo de movimiento de efectivo de un turno.
enum CashMovementType {
  /// Entrada de dinero.
  income,

  /// Salida de dinero.
  expense,
}

/// Medio de pago de un movimiento de caja.
enum CashMovementMedium {
  /// Efectivo.
  cash,

  /// Transferencia bancaria.
  transfer,
}

/// Movimiento de caja de ejemplo para la pantalla de turno activo.
class MockCashMovement {
  /// Crea el [MockCashMovement].
  const new({required this.time, required this.reason, required this.type, required this.medium, required this.amount});

  /// Hora del movimiento (texto ya formateado, ej. `08:35`).
  final String time;

  /// Motivo del movimiento.
  final String reason;

  /// Tipo de movimiento (ingreso o salida).
  final CashMovementType type;

  /// Medio de pago.
  final CashMovementMedium medium;

  /// Valor del movimiento en unidad mínima de la moneda (siempre positivo).
  final int amount;
}

/// Turno de caja de ejemplo para la pantalla de turno activo.
class MockShift {
  /// Crea el [MockShift].
  const new({
    required this.openedAtLabel,
    required this.cashierName,
    required this.initialBase,
    required this.cashSales,
    required this.additionalIncome,
    required this.cashExpenses,
    required this.transfers,
    required this.totalSold,
  });

  /// Hora de apertura (texto ya formateado, ej. `08:25 a.m.`).
  final String openedAtLabel;

  /// Nombre del cajero responsable.
  final String cashierName;

  /// Base inicial con la que arrancó el turno (unidad mínima).
  final int initialBase;

  /// Ventas cobradas en efectivo (unidad mínima).
  final int cashSales;

  /// Ingresos adicionales en efectivo (unidad mínima).
  final int additionalIncome;

  /// Salidas de efectivo (unidad mínima).
  final int cashExpenses;

  /// Ventas cobradas por transferencia (unidad mínima).
  final int transfers;

  /// Total vendido en el turno (unidad mínima).
  final int totalSold;

  /// Efectivo que debería haber en caja al cierre.
  int get expectedCash => initialBase + cashSales + additionalIncome - cashExpenses;

  /// Crea una copia con los valores indicados reemplazados.
  MockShift copyWith({
    int? initialBase,
    int? cashSales,
    int? additionalIncome,
    int? cashExpenses,
    int? transfers,
    int? totalSold,
  }) {
    return MockShift(
      openedAtLabel: openedAtLabel,
      cashierName: cashierName,
      initialBase: initialBase ?? this.initialBase,
      cashSales: cashSales ?? this.cashSales,
      additionalIncome: additionalIncome ?? this.additionalIncome,
      cashExpenses: cashExpenses ?? this.cashExpenses,
      transfers: transfers ?? this.transfers,
      totalSold: totalSold ?? this.totalSold,
    );
  }
}

/// Turno activo mock de la sección Turno.
const mockShift = MockShift(
  openedAtLabel: '08:25 a. m.',
  cashierName: 'Helkin Chacón',
  initialBase: 100000,
  cashSales: 100000,
  additionalIncome: 20000,
  cashExpenses: 50000,
  transfers: 150000,
  totalSold: 250000,
);

/// Movimientos de caja mock del turno activo.
const mockCashMovements = <MockCashMovement>[
  MockCashMovement(
    time: '08:35',
    reason: 'Compra de hielo',
    type: CashMovementType.expense,
    medium: CashMovementMedium.cash,
    amount: 50000,
  ),
  MockCashMovement(
    time: '09:12',
    reason: 'Venta mesa 3',
    type: CashMovementType.income,
    medium: CashMovementMedium.cash,
    amount: 100000,
  ),
  MockCashMovement(
    time: '10:05',
    reason: 'Ingreso adicional',
    type: CashMovementType.income,
    medium: CashMovementMedium.cash,
    amount: 20000,
  ),
  MockCashMovement(
    time: '10:30',
    reason: 'Venta domicilio',
    type: CashMovementType.income,
    medium: CashMovementMedium.transfer,
    amount: 150000,
  ),
];
