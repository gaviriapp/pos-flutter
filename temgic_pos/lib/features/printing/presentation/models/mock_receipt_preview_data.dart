import 'package:temgic_pos/features/printing/presentation/models/receipt_preview_data.dart';

/// Datos mock de la vista previa del recibo.
const ReceiptPreviewData mockReceiptPreview = ReceiptPreviewData(
  businessName: 'La Esquina',
  address: 'Cra. 6 #12-30',
  phone: '300 555 0123',
  cashierName: 'María G.',
  saleNumber: '1044',
  time: '18:42',
  items: [
    ReceiptPreviewItemData(quantity: 2, name: 'Hamburguesa clásica', unitPrice: 18000),
    ReceiptPreviewItemData(quantity: 2, name: 'Papas medianas', unitPrice: 6000),
  ],
  paymentLabel: 'Efectivo',
  received: 50000,
  change: 2000,
);
