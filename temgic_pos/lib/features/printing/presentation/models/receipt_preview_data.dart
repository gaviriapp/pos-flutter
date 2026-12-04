/// Ítem mock de la vista previa del recibo.
class ReceiptPreviewItemData {
  /// Crea el ítem.
  const new({required this.quantity, required this.name, required this.unitPrice});

  /// Cantidad vendida.
  final int quantity;

  /// Nombre del producto.
  final String name;

  /// Precio unitario en la unidad mínima de la moneda.
  final int unitPrice;

  /// Total del ítem.
  int get total => quantity * unitPrice;
}

/// Datos mock de la vista previa del recibo.
class ReceiptPreviewData {
  /// Crea los datos.
  const new({
    required this.businessName,
    required this.address,
    required this.phone,
    required this.cashierName,
    required this.saleNumber,
    required this.time,
    required this.items,
    required this.paymentLabel,
    required this.received,
    required this.change,
  });

  /// Nombre del negocio.
  final String businessName;

  /// Dirección del negocio.
  final String address;

  /// Teléfono del negocio.
  final String phone;

  /// Nombre del cajero.
  final String cashierName;

  /// Número de venta.
  final String saleNumber;

  /// Hora de la venta.
  final String time;

  /// Ítems vendidos.
  final List<ReceiptPreviewItemData> items;

  /// Medio de pago.
  final String paymentLabel;

  /// Monto recibido.
  final int received;

  /// Cambio entregado.
  final int change;

  /// Total de la venta.
  int get total => items.fold(0, (sum, item) => sum + item.total);
}
