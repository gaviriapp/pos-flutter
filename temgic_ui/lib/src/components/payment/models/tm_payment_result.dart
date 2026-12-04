import 'package:flutter/foundation.dart';

/// Resultado de un pago confirmado en `TmPaymentDialog`.
///
/// Es solo información visual capturada por el componente: la aplicación
/// consumidora decide qué hacer con ella (registrar el pago, llamar una API,
/// imprimir recibo, etc.).
@immutable
class TmPaymentResult {
  const TmPaymentResult({required this.total, this.methodId, this.amountReceived, this.change});

  /// Total a pagar
  final num total;

  /// Id del método de pago seleccionado (`TmSelectItem.id`)
  final int? methodId;

  /// Valor recibido (solo cuando el método lo requiere)
  final num? amountReceived;

  /// Cambio calculado (`amountReceived - total`, si aplica)
  final num? change;
}
