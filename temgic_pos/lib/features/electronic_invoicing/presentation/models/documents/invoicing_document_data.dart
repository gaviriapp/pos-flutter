/// Estado de un documento de facturación electrónica.
enum InvoicingDocumentStatus {
  /// Documento emitido y validado.
  issued(label: 'Emitida'),

  /// Documento pendiente de validación.
  pending(label: 'Pendiente'),

  /// Documento con error de validación.
  error(label: 'Con error');

  new({required this.label});

  /// Texto visible del estado.
  final String label;
}

/// Documento de facturación electrónica.
class InvoicingDocumentData {
  /// Crea el documento.
  const new({
    required this.id,
    required this.issuedAt,
    required this.saleNumber,
    required this.customerName,
    required this.total,
    required this.status,
    this.invoiceNumber,
  });

  /// Identificador único.
  final String id;

  /// Fecha y hora de emisión.
  final DateTime issuedAt;

  /// Número de la venta asociada.
  final String saleNumber;

  /// Nombre del cliente.
  final String customerName;

  /// Total de la venta en unidad mínima.
  final int total;

  /// Estado del documento.
  final InvoicingDocumentStatus status;

  /// Número de factura asignado, si existe.
  final String? invoiceNumber;
}
