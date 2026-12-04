/// Tipo de diferencia de un cierre de caja.
enum CashClosureDifferenceType {
  /// Cuadre exacto.
  exact,

  /// Faltante de efectivo.
  short,

  /// Sobrante de efectivo.
  over,
}

/// Tipo de movimiento de efectivo de un cierre.
enum CashClosureMovementType {
  /// Ingreso de efectivo.
  income,

  /// Salida de efectivo.
  outgoing,
}

/// Fila de la tabla de cierres de caja.
class CashClosureData {
  /// Crea el cierre.
  const new({
    required this.number,
    required this.closedAt,
    required this.responsible,
    required this.totalSold,
    required this.difference,
    required this.differenceType,
  });

  /// Número de cierre.
  final String number;

  /// Fecha y hora de cierre.
  final DateTime closedAt;

  /// Responsable del turno.
  final String responsible;

  /// Total vendido del turno.
  final int totalSold;

  /// Diferencia absoluta de efectivo.
  final int difference;

  /// Tipo de diferencia.
  final CashClosureDifferenceType differenceType;
}

/// Resumen del listado de cierres.
class CashClosuresSummaryData {
  /// Crea el resumen.
  const new({required this.count, required this.withDifference});

  /// Total de cierres.
  final int count;

  /// Cierres con diferencia.
  final int withDifference;
}

/// Detalle completo de un cierre de caja.
class CashClosureDetailData {
  /// Crea el detalle.
  const new({
    required this.number,
    required this.responsible,
    required this.openedAt,
    required this.closedAt,
    required this.baseAmount,
    required this.cashSales,
    required this.manualIncome,
    required this.manualExpenses,
    required this.expectedCash,
    required this.countedCash,
    required this.difference,
    required this.differenceType,
    required this.salesCount,
    required this.cashSalesTotal,
    required this.transferSalesTotal,
    required this.totalSold,
    required this.movements,
  });

  /// Número de cierre.
  final String number;

  /// Responsable del turno.
  final String responsible;

  /// Fecha y hora de apertura.
  final DateTime openedAt;

  /// Fecha y hora de cierre.
  final DateTime closedAt;

  /// Base inicial.
  final int baseAmount;

  /// Ventas cobradas en efectivo.
  final int cashSales;

  /// Ingresos manuales.
  final int manualIncome;

  /// Salidas manuales.
  final int manualExpenses;

  /// Efectivo esperado.
  final int expectedCash;

  /// Efectivo contado.
  final int countedCash;

  /// Diferencia absoluta.
  final int difference;

  /// Tipo de diferencia.
  final CashClosureDifferenceType differenceType;

  /// Cantidad de ventas del turno.
  final int salesCount;

  /// Total vendido en efectivo.
  final int cashSalesTotal;

  /// Total vendido por transferencia.
  final int transferSalesTotal;

  /// Total vendido del turno.
  final int totalSold;

  /// Movimientos de efectivo del cierre.
  final List<CashClosureMovementData> movements;
}

/// Movimiento de efectivo de un cierre.
class CashClosureMovementData {
  /// Crea el movimiento.
  const new({
    required this.id,
    required this.time,
    required this.type,
    required this.concept,
    required this.registeredBy,
    required this.amount,
    this.observation,
  });

  /// Identificador del movimiento.
  final String id;

  /// Hora del movimiento.
  final DateTime time;

  /// Tipo de movimiento.
  final CashClosureMovementType type;

  /// Concepto del movimiento.
  final String concept;

  /// Usuario que registró el movimiento.
  final String registeredBy;

  /// Valor absoluto del movimiento.
  final int amount;

  /// Observación opcional.
  final String? observation;

  /// Si el movimiento es un ingreso.
  bool get isIncome => type == CashClosureMovementType.income;

  /// Si el movimiento puede expandirse para ver la observación.
  bool get canExpand => observation != null;
}
