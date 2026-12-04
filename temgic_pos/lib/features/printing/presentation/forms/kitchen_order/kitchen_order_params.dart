import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_config_data.dart';

/// Parámetros del formulario de la comanda de cocina.
class KitchenOrderParams {
  /// Crea los params.
  const new({
    required this.printerId,
    required this.textSize,
    required this.groupSameProducts,
    required this.highlightPreparationNotes,
    required this.showOrderTaker,
  });

  /// Impresora asignada a la comanda.
  final String printerId;

  /// Tamaño del texto.
  final KitchenOrderTextSize textSize;

  /// Si agrupa productos iguales.
  final bool groupSameProducts;

  /// Si resalta las notas de preparación.
  final bool highlightPreparationNotes;

  /// Si muestra quién tomó el pedido.
  final bool showOrderTaker;
}
