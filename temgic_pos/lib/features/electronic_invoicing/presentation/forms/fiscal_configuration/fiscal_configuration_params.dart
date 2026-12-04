/// Parámetros capturados en el formulario de configuración fiscal.
class FiscalConfigurationParams {
  /// Crea los params.
  const new({required this.rangeId, required this.sendInvoiceByEmail});

  /// Rango de numeración seleccionado.
  final String rangeId;

  /// Si envía la factura por correo automáticamente.
  final bool sendInvoiceByEmail;
}
