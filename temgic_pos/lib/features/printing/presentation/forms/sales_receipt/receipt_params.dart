/// Parámetros del formulario del recibo de venta.
class ReceiptParams {
  /// Crea los params.
  const new({
    required this.printerId,
    required this.showLogo,
    required this.showAddressAndPhone,
    required this.showUnitPrice,
    required this.showCashierName,
    required this.footerMessage,
  });

  /// Impresora asignada al recibo.
  final String printerId;

  /// Si muestra el logo del negocio.
  final bool showLogo;

  /// Si muestra la dirección y el teléfono.
  final bool showAddressAndPhone;

  /// Si muestra el precio unitario de cada ítem.
  final bool showUnitPrice;

  /// Si muestra el nombre del cajero.
  final bool showCashierName;

  /// Mensaje al pie del recibo.
  final String footerMessage;
}
