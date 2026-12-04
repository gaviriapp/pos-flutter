import 'package:temgic_pos/features/reports/presentation/models/cash_closures/cash_closure_models.dart';

/// Responsables disponibles para filtrar cierres.
const List<String> mockCashClosureResponsibles = ['Helkin Chacón', 'María Gómez', 'Carlos Ruiz', 'Laura Pérez'];

/// Movimientos mock del cierre #0032.
final List<CashClosureMovementData> mockCashClosureMovements = [
  CashClosureMovementData(
    id: 'm1',
    time: DateTime(2026, 10, 29, 9),
    type: CashClosureMovementType.income,
    concept: 'Fondo inicial',
    registeredBy: 'Helkin Chacón',
    amount: 100000,
  ),
  CashClosureMovementData(
    id: 'm2',
    time: DateTime(2026, 10, 29, 11, 20),
    type: CashClosureMovementType.income,
    concept: 'Ingreso manual',
    registeredBy: 'Helkin Chacón',
    amount: 50000,
  ),
  CashClosureMovementData(
    id: 'm3',
    time: DateTime(2026, 10, 29, 14, 10),
    type: CashClosureMovementType.outgoing,
    concept: 'Compra de hielo',
    registeredBy: 'Helkin Chacón',
    amount: 30000,
    observation: 'Compra de hielo para el servicio de la tarde.',
  ),
];

/// Cierres mock del período.
final List<CashClosureData> mockCashClosures = [
  CashClosureData(
    number: '0032',
    closedAt: DateTime(2026, 10, 29, 22, 15),
    responsible: 'Helkin Chacón',
    totalSold: 1100000,
    difference: 5000,
    differenceType: CashClosureDifferenceType.short,
  ),
  CashClosureData(
    number: '0031',
    closedAt: DateTime(2026, 10, 29, 16, 40),
    responsible: 'María Gómez',
    totalSold: 850000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0030',
    closedAt: DateTime(2026, 10, 28, 22, 5),
    responsible: 'Carlos Ruiz',
    totalSold: 1250000,
    difference: 12000,
    differenceType: CashClosureDifferenceType.over,
  ),
  CashClosureData(
    number: '0029',
    closedAt: DateTime(2026, 10, 28, 15, 30),
    responsible: 'Helkin Chacón',
    totalSold: 640000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0028',
    closedAt: DateTime(2026, 10, 27, 22, 10),
    responsible: 'Laura Pérez',
    totalSold: 980000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0027',
    closedAt: DateTime(2026, 10, 27, 16),
    responsible: 'María Gómez',
    totalSold: 720000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0026',
    closedAt: DateTime(2026, 10, 26, 22, 20),
    responsible: 'Carlos Ruiz',
    totalSold: 1400000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0025',
    closedAt: DateTime(2026, 10, 26, 15, 15),
    responsible: 'Helkin Chacón',
    totalSold: 560000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0024',
    closedAt: DateTime(2026, 10, 25, 22),
    responsible: 'Laura Pérez',
    totalSold: 1050000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0023',
    closedAt: DateTime(2026, 10, 25, 16, 30),
    responsible: 'María Gómez',
    totalSold: 690000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0022',
    closedAt: DateTime(2026, 10, 24, 22, 10),
    responsible: 'Carlos Ruiz',
    totalSold: 1200000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
  CashClosureData(
    number: '0021',
    closedAt: DateTime(2026, 10, 24, 15, 45),
    responsible: 'Helkin Chacón',
    totalSold: 610000,
    difference: 0,
    differenceType: CashClosureDifferenceType.exact,
  ),
];

/// Resumen mock de cierres.
const CashClosuresSummaryData mockCashClosuresSummary = CashClosuresSummaryData(count: 12, withDifference: 2);

/// Detalle mock del cierre #0032.
final CashClosureDetailData mockCashClosureDetail = CashClosureDetailData(
  number: '0032',
  responsible: 'Helkin Chacón',
  openedAt: DateTime(2026, 10, 29, 9),
  closedAt: DateTime(2026, 10, 29, 22, 15),
  baseAmount: 100000,
  cashSales: 660000,
  manualIncome: 50000,
  manualExpenses: 30000,
  expectedCash: 780000,
  countedCash: 775000,
  difference: 5000,
  differenceType: CashClosureDifferenceType.short,
  salesCount: 44,
  cashSalesTotal: 660000,
  transferSalesTotal: 440000,
  totalSold: 1100000,
  movements: mockCashClosureMovements,
);

/// Construye el detalle de un cierre a partir de su fila.
CashClosureDetailData buildCashClosureDetail(CashClosureData closure) {
  if (closure.number == mockCashClosureDetail.number) {
    return mockCashClosureDetail;
  }

  final cashSales = (closure.totalSold * 0.6).round();
  final expectedCash = 100000 + cashSales + 50000 - 30000;
  final countedCash = switch (closure.differenceType) {
    CashClosureDifferenceType.short => expectedCash - closure.difference,
    CashClosureDifferenceType.over => expectedCash + closure.difference,
    CashClosureDifferenceType.exact => expectedCash,
  };

  return CashClosureDetailData(
    number: closure.number,
    responsible: closure.responsible,
    openedAt: closure.closedAt.subtract(const Duration(hours: 8)),
    closedAt: closure.closedAt,
    baseAmount: 100000,
    cashSales: cashSales,
    manualIncome: 50000,
    manualExpenses: 30000,
    expectedCash: expectedCash,
    countedCash: countedCash,
    difference: closure.difference,
    differenceType: closure.differenceType,
    salesCount: (closure.totalSold / 25000).round(),
    cashSalesTotal: cashSales,
    transferSalesTotal: closure.totalSold - cashSales,
    totalSold: closure.totalSold,
    movements: mockCashClosureMovements,
  );
}
