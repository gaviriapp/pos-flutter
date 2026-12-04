import 'package:temgic_pos/features/payment_methods/presentation/models/payment_method_config_data.dart';

/// Métodos de pago mock de la configuración.
const List<PaymentMethodConfigData> mockPaymentMethods = [
  PaymentMethodConfigData(id: 'pm1', name: 'Efectivo', isActive: true),
  PaymentMethodConfigData(id: 'pm2', name: 'Transferencia', isActive: true),
  PaymentMethodConfigData(id: 'pm3', name: 'Tarjeta', isActive: false),
];
