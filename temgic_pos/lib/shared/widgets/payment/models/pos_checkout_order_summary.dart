/// Resumen de la orden que se muestra en el checkout.
class PosCheckoutOrderSummary {
  /// Crea el [PosCheckoutOrderSummary].
  const new({
    required this.productCount,
    required this.orderTypeLabel,
    required this.productsTotal,
    required this.packagingTotal,
    required this.deliveryTotal,
    required this.total,
  });

  /// Cantidad total de productos.
  final int productCount;

  /// Etiqueta del tipo de pedido (ej. `A domicilio`).
  final String orderTypeLabel;

  /// Total de productos.
  final int productsTotal;

  /// Total de empaques.
  final int packagingTotal;

  /// Total de domicilio.
  final int deliveryTotal;

  /// Total a cobrar.
  final int total;
}
