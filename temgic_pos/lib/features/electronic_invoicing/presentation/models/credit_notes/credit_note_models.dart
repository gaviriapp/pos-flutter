/// Estado de una nota crédito.
enum CreditNoteStatus {
  /// Nota validada por la DIAN.
  validated(label: 'Validada'),

  /// Nota pendiente de validación.
  pending(label: 'Pendiente'),

  /// Nota rechazada.
  rejected(label: 'Rechazada');

  new({required this.label});

  /// Texto visible del estado.
  final String label;
}

/// Ajuste aplicado por una nota crédito.
class CreditNoteAdjustmentData {
  /// Crea el ajuste.
  const new({required this.quantity, required this.description, required this.amount, this.note});

  /// Cantidad de unidades ajustadas.
  final int quantity;

  /// Descripción del producto o servicio.
  final String description;

  /// Valor del ajuste.
  final int amount;

  /// Nota adicional sobre el ajuste.
  final String? note;
}

/// Nota crédito que corrige una factura electrónica.
class CreditNoteData {
  /// Crea la nota crédito.
  const new({
    required this.number,
    required this.issuedAt,
    required this.invoiceNumber,
    required this.customerName,
    required this.reason,
    required this.value,
    required this.status,
    required this.adjustment,
  });

  /// Número de la nota crédito.
  final String number;

  /// Fecha y hora de emisión.
  final DateTime issuedAt;

  /// Factura original corregida.
  final String invoiceNumber;

  /// Cliente de la factura original.
  final String customerName;

  /// Motivo de la corrección.
  final String reason;

  /// Valor de la nota.
  final int value;

  /// Estado de la nota.
  final CreditNoteStatus status;

  /// Detalle del ajuste.
  final CreditNoteAdjustmentData adjustment;
}
