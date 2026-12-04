/// Datos de facturación capturados en el checkout.
class PosInvoiceData {
  /// Crea el [PosInvoiceData].
  const new({
    required this.documentType,
    required this.documentNumber,
    required this.customerName,
    required this.customerEmail,
  });

  /// Tipo de documento (ej. `CC`).
  final String documentType;

  /// Número de documento.
  final String documentNumber;

  /// Nombre completo o razón social.
  final String customerName;

  /// Correo electrónico.
  final String customerEmail;
}
