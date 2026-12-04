import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_config_data.dart';

/// Configuración mock de la comanda de cocina.
const KitchenOrderConfigData mockKitchenOrderConfig = KitchenOrderConfigData(
  printerId: 'printer-2',
  textSize: KitchenOrderTextSize.large,
  groupSameProducts: true,
  highlightPreparationNotes: true,
  showOrderTaker: false,
);
