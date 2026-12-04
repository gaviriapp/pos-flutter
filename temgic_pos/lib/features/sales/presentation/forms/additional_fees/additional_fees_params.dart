/// Parámetros capturados en el formulario de cobros adicionales.
class AdditionalFeesParams {
  /// Crea los params.
  const new({
    required this.packagingEnabled,
    required this.packagingFee,
    required this.packagingMode,
    required this.deliveryEnabled,
    required this.deliveryFee,
    required this.allowDeliveryAdjustment,
  });

  /// Si el cobro de empaques está habilitado.
  final bool packagingEnabled;

  /// Valor del empaque en unidad mínima de la moneda.
  final int packagingFee;

  /// Forma de cobro del empaque (`1` por pedido, `2` por unidad para llevar).
  final int packagingMode;

  /// Si el cobro de domicilio está habilitado.
  final bool deliveryEnabled;

  /// Valor predeterminado del domicilio en unidad mínima de la moneda.
  final int deliveryFee;

  /// Si se permite ajustar el domicilio en cada pedido.
  final bool allowDeliveryAdjustment;
}
