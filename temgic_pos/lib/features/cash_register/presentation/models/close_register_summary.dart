/// Resumen del turno que se muestra al cerrar la caja.
class CloseRegisterSummary {
  /// Crea el [CloseRegisterSummary].
  const new({
    required this.cashierName,
    required this.openedAtLabel,
    required this.initialBase,
    required this.cashSales,
    required this.additionalIncome,
    required this.cashExpenses,
    required this.transfers,
    required this.expectedCash,
  });

  /// Nombre del cajero responsable del turno.
  final String cashierName;

  /// Hora de apertura ya formateada (ej. `08:25 a. m.`).
  final String openedAtLabel;

  /// Base inicial con la que arrancó el turno.
  final int initialBase;

  /// Ventas cobradas en efectivo.
  final int cashSales;

  /// Ingresos adicionales en efectivo.
  final int additionalIncome;

  /// Salidas de efectivo.
  final int cashExpenses;

  /// Ventas cobradas por transferencia.
  final int transfers;

  /// Efectivo que debería haber en caja.
  final int expectedCash;
}
