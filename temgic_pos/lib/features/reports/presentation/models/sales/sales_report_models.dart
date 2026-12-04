/// Presets de período del reporte de ventas.
enum SalesPeriodPreset {
  /// Ventas de hoy.
  today(id: 1, label: 'Hoy'),

  /// Ventas de los últimos siete días.
  lastSevenDays(id: 2, label: 'Últimos 7 días'),

  /// Ventas del mes actual.
  thisMonth(id: 3, label: 'Este mes'),

  /// Rango seleccionado manualmente.
  custom(id: 4, label: 'Personalizado');

  new({required this.id, required this.label});

  /// Id usado por los componentes de selección.
  final int id;

  /// Texto visible.
  final String label;

  /// Busca un preset por su [id].
  static SalesPeriodPreset fromId(int? id) {
    for (final preset in values) {
      if (preset.id == id) {
        return preset;
      }
    }
    return SalesPeriodPreset.lastSevenDays;
  }
}

/// Estado del documento electrónico de una venta.
enum SalesDocumentStatus {
  /// Documento emitido correctamente.
  issued(label: 'Emitida'),

  /// Documento pendiente de emisión.
  pending(label: 'Pendiente'),

  /// Documento con error de emisión.
  error(label: 'Error');

  new({required this.label});

  /// Texto visible.
  final String label;
}

/// Método de pago de una venta.
enum SalesPaymentMethod {
  /// Pago en efectivo.
  cash(label: 'Efectivo'),

  /// Pago por transferencia.
  transfer(label: 'Transferencia');

  new({required this.label});

  /// Texto visible.
  final String label;
}

/// Tipo de pedido de una venta.
enum SalesOrderType {
  /// Consumo en el local.
  dineIn(label: 'En el local'),

  /// Pedido para llevar.
  takeaway(label: 'Para llevar'),

  /// Pedido a domicilio.
  delivery(label: 'Domicilio');

  new({required this.label});

  /// Texto visible.
  final String label;
}

/// Resumen financiero del período seleccionado.
class SalesSummaryData {
  /// Crea el resumen.
  const new({
    required this.totalSold,
    required this.salesCount,
    required this.averagePerSale,
    required this.cashTotal,
    required this.transferTotal,
    required this.pendingDocuments,
    required this.errorDocuments,
    required this.days,
  });

  /// Total vendido en el período.
  final int totalSold;

  /// Cantidad de ventas realizadas.
  final int salesCount;

  /// Promedio por venta.
  final int averagePerSale;

  /// Total cobrado en efectivo.
  final int cashTotal;

  /// Total cobrado por transferencia.
  final int transferTotal;

  /// Documentos pendientes.
  final int pendingDocuments;

  /// Documentos con error.
  final int errorDocuments;

  /// Desglose diario.
  final List<SalesDayData> days;
}

/// Resumen de ventas de un día.
class SalesDayData {
  /// Crea el resumen diario.
  const new({required this.date, required this.salesCount, required this.cash, required this.transfer});

  /// Fecha del día.
  final DateTime date;

  /// Cantidad de ventas del día.
  final int salesCount;

  /// Total cobrado en efectivo.
  final int cash;

  /// Total cobrado por transferencia.
  final int transfer;

  /// Total vendido del día.
  int get total => cash + transfer;
}

/// Fila de la tabla de transacciones.
class SalesTransactionData {
  /// Crea la transacción.
  const new({
    required this.number,
    required this.dateTime,
    required this.orderType,
    required this.orderLabel,
    required this.paymentMethod,
    required this.total,
    required this.documentStatus,
    required this.invoiceNumber,
    this.paid = true,
  });

  /// Número de venta.
  final String number;

  /// Fecha y hora de la venta.
  final DateTime dateTime;

  /// Tipo de pedido.
  final SalesOrderType orderType;

  /// Texto visible del pedido (mesa, para llevar, domicilio).
  final String orderLabel;

  /// Método de pago.
  final SalesPaymentMethod paymentMethod;

  /// Total de la venta.
  final int total;

  /// Estado del documento electrónico.
  final SalesDocumentStatus documentStatus;

  /// Número de factura electrónica.
  final String invoiceNumber;

  /// Si la venta está pagada.
  final bool paid;
}

/// Resumen del listado de transacciones.
class SalesTransactionsSummaryData {
  /// Crea el resumen.
  const new({required this.salesCount, required this.totalSold});

  /// Cantidad de ventas del filtro.
  final int salesCount;

  /// Total vendido del filtro.
  final int totalSold;
}

/// Detalle completo de una venta seleccionada.
class SalesSaleDetailData {
  /// Crea el detalle.
  const new({
    required this.saleNumber,
    required this.dateTime,
    required this.orderLabel,
    required this.paymentMethod,
    required this.items,
    required this.subtotal,
    required this.cashReceived,
    required this.change,
    required this.invoice,
  });

  /// Número de venta.
  final String saleNumber;

  /// Fecha y hora.
  final DateTime dateTime;

  /// Texto visible del pedido.
  final String orderLabel;

  /// Método de pago.
  final SalesPaymentMethod paymentMethod;

  /// Productos vendidos.
  final List<SalesSaleItemData> items;

  /// Subtotal de la venta.
  final int subtotal;

  /// Monto recibido.
  final int cashReceived;

  /// Cambio entregado.
  final int change;

  /// Datos de facturación electrónica.
  final SalesInvoiceData invoice;
}

/// Producto incluido en el detalle de una venta.
class SalesSaleItemData {
  /// Crea el ítem.
  const new({required this.quantity, required this.name, required this.unitPrice});

  /// Cantidad.
  final int quantity;

  /// Nombre del producto.
  final String name;

  /// Precio unitario.
  final int unitPrice;

  /// Subtotal del ítem.
  int get subtotal => quantity * unitPrice;
}

/// Datos de facturación electrónica de una venta.
class SalesInvoiceData {
  /// Crea los datos de facturación.
  const new({
    required this.status,
    required this.number,
    required this.customerName,
    required this.documentType,
    required this.documentNumber,
    required this.email,
  });

  /// Estado del documento.
  final SalesDocumentStatus status;

  /// Número de factura.
  final String number;

  /// Nombre o razón social del cliente.
  final String customerName;

  /// Tipo de documento.
  final String documentType;

  /// Número de documento.
  final String documentNumber;

  /// Correo electrónico.
  final String email;
}
