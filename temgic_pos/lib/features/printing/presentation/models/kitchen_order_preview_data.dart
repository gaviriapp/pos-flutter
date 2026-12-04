/// Ítem mock de la vista previa de la comanda.
class KitchenOrderPreviewItemData {
  /// Crea el ítem.
  const new({required this.name, required this.quantity, this.note});

  /// Nombre del producto.
  final String name;

  /// Cantidad pedida.
  final int quantity;

  /// Nota de preparación.
  final String? note;

  /// Crea una copia con la cantidad indicada.
  KitchenOrderPreviewItemData copyWith({int? quantity}) {
    return KitchenOrderPreviewItemData(name: name, quantity: quantity ?? this.quantity, note: note);
  }
}

/// Datos mock de la vista previa de la comanda.
class KitchenOrderPreviewData {
  /// Crea los datos.
  const new({
    required this.tableLabel,
    required this.orderNumber,
    required this.time,
    required this.takerName,
    required this.items,
  });

  /// Mesa o ubicación.
  final String tableLabel;

  /// Número de pedido.
  final String orderNumber;

  /// Hora del pedido.
  final String time;

  /// Nombre de quien tomó el pedido.
  final String takerName;

  /// Ítems del pedido.
  final List<KitchenOrderPreviewItemData> items;

  /// Ítems agrupados por producto y nota.
  List<KitchenOrderPreviewItemData> get groupedItems {
    final grouped = <String, KitchenOrderPreviewItemData>{};

    for (final item in items) {
      final key = '${item.name.trim().toLowerCase()}|${(item.note ?? '').trim().toLowerCase()}';
      final existing = grouped[key];
      grouped[key] = existing == null ? item : existing.copyWith(quantity: existing.quantity + item.quantity);
    }

    return grouped.values.toList();
  }
}
