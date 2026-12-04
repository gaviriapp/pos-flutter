import 'package:temgic_pos/shared/widgets/payment/models/pos_invoice_data.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_payment_method.dart';

/// Datos capturados al confirmar un cobro.
class PosPaymentDetails {
  /// Crea el [PosPaymentDetails].
  const new({
    required this.method,
    required this.total,
    required this.cashReceived,
    required this.change,
    this.invoice,
  });

  /// Método de pago seleccionado.
  final PosPaymentMethod method;

  /// Total cobrado.
  final int total;

  /// Efectivo recibido. Es `0` cuando el pago es por transferencia.
  final int cashReceived;

  /// Cambio calculado. Es `0` cuando el pago es por transferencia.
  final int change;

  /// Datos de facturación, si el cliente la solicitó.
  final PosInvoiceData? invoice;
}
