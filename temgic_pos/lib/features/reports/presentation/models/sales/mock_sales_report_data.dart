import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';

/// Inicio del período mock por defecto.
final DateTime mockReportStartDate = DateTime(2026, 10, 23);

/// Fin del período mock por defecto.
final DateTime mockReportEndDate = DateTime(2026, 10, 29);

/// Días del resumen mock.
final List<SalesDayData> mockSalesDays = [
  SalesDayData(date: DateTime(2026, 10, 23), salesCount: 42, cash: 500000, transfer: 300000),
  SalesDayData(date: DateTime(2026, 10, 24), salesCount: 48, cash: 600000, transfer: 400000),
  SalesDayData(date: DateTime(2026, 10, 25), salesCount: 51, cash: 650000, transfer: 450000),
  SalesDayData(date: DateTime(2026, 10, 26), salesCount: 46, cash: 800000, transfer: 500000),
  SalesDayData(date: DateTime(2026, 10, 27), salesCount: 55, cash: 850000, transfer: 550000),
  SalesDayData(date: DateTime(2026, 10, 28), salesCount: 39, cash: 650000, transfer: 450000),
  SalesDayData(date: DateTime(2026, 10, 29), salesCount: 39, cash: 750000, transfer: 550000),
];

/// Resumen mock del período.
final SalesSummaryData mockSalesSummary = SalesSummaryData(
  totalSold: 8000000,
  salesCount: 320,
  averagePerSale: 25000,
  cashTotal: 4800000,
  transferTotal: 3200000,
  pendingDocuments: 3,
  errorDocuments: 1,
  days: mockSalesDays,
);

/// Resumen mock del listado de transacciones.
const SalesTransactionsSummaryData mockSalesTransactionsSummary = SalesTransactionsSummaryData(
  salesCount: 44,
  totalSold: 1800000,
);

/// Transacciones mock del listado.
final List<SalesTransactionData> mockSalesTransactions = [
  for (var index = 0; index < 21; index++)
    SalesTransactionData(
      number: '${1044 - index}',
      dateTime: DateTime(2026, 10, 29 - (index ~/ 3), 10 + (index % 3) * 3, 15),
      orderType: _orderTypeFor(index),
      orderLabel: _orderLabelFor(index),
      paymentMethod: index.isEven ? SalesPaymentMethod.cash : SalesPaymentMethod.transfer,
      total: 31000 - index * 1000,
      documentStatus: _documentStatusFor(index),
      invoiceNumber: 'FE-${1044 - index}',
    ),
];

/// Productos mock del detalle de venta.
const List<SalesSaleItemData> mockSaleItems = [
  SalesSaleItemData(quantity: 1, name: 'Hamburguesa clásica', unitPrice: 17000),
  SalesSaleItemData(quantity: 1, name: 'Papas fritas', unitPrice: 8000),
  SalesSaleItemData(quantity: 1, name: 'Limonada natural', unitPrice: 6000),
];

/// Factura mock del detalle de venta.
const SalesInvoiceData mockSaleInvoice = SalesInvoiceData(
  status: SalesDocumentStatus.issued,
  number: 'FE-1044',
  customerName: 'María Fernanda Gómez',
  documentType: 'CC',
  documentNumber: '1.020.345.678',
  email: 'maria.gomez@email.com',
);

/// Detalle mock de la venta #1044.
final SalesSaleDetailData mockSalesSaleDetail = SalesSaleDetailData(
  saleNumber: '1044',
  dateTime: DateTime(2026, 10, 29, 10, 15),
  orderLabel: 'Mesa 5',
  paymentMethod: SalesPaymentMethod.cash,
  items: mockSaleItems,
  subtotal: 31000,
  cashReceived: 50000,
  change: 19000,
  invoice: mockSaleInvoice,
);

SalesOrderType _orderTypeFor(int index) {
  return switch (index % 3) {
    0 => SalesOrderType.dineIn,
    1 => SalesOrderType.takeaway,
    _ => SalesOrderType.delivery,
  };
}

String _orderLabelFor(int index) {
  if (index == 0) {
    return 'Mesa 5';
  }
  return switch (_orderTypeFor(index)) {
    SalesOrderType.dineIn => 'Mesa ${(index % 8) + 1}',
    SalesOrderType.takeaway => 'Para llevar',
    SalesOrderType.delivery => 'Domicilio',
  };
}

SalesDocumentStatus _documentStatusFor(int index) {
  if (index % 7 == 5) {
    return SalesDocumentStatus.pending;
  }
  if (index % 11 == 7) {
    return SalesDocumentStatus.error;
  }
  return SalesDocumentStatus.issued;
}
