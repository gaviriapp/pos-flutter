import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_preview_data.dart';

/// Datos mock de la vista previa de la comanda.
const KitchenOrderPreviewData mockKitchenOrderPreview = KitchenOrderPreviewData(
  tableLabel: 'MESA 5',
  orderNumber: '1044',
  time: '18:42',
  takerName: 'María G.',
  items: [
    KitchenOrderPreviewItemData(name: 'Hamburguesa clásica', quantity: 1, note: 'Sin cebolla'),
    KitchenOrderPreviewItemData(name: 'Hamburguesa clásica', quantity: 1),
    KitchenOrderPreviewItemData(name: 'Papas medianas', quantity: 1),
    KitchenOrderPreviewItemData(name: 'Papas medianas', quantity: 1),
  ],
);
