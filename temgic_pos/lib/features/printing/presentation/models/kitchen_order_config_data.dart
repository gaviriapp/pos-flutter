/// Tamaño de texto de la comanda.
enum KitchenOrderTextSize {
  /// Texto normal.
  normal(label: 'Normal'),

  /// Texto grande.
  large(label: 'Grande');

  new({required this.label});

  /// Texto visible.
  final String label;
}

/// Configuración de la comanda de cocina.
class KitchenOrderConfigData {
  /// Crea la configuración.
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
