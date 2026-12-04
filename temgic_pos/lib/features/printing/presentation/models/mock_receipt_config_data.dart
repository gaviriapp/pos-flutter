import 'package:temgic_pos/features/printing/presentation/models/receipt_config_data.dart';

/// Configuración mock del recibo de venta.
const ReceiptConfigData mockReceiptConfig = ReceiptConfigData(
  printerId: 'printer-1',
  showLogo: true,
  showAddressAndPhone: true,
  showUnitPrice: true,
  showCashierName: false,
  footerMessage: '¡Gracias por tu compra!',
);
