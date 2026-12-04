/// Tipo de pedido de una venta.
enum SalesOrderType {
  /// Consumo en el local; requiere seleccionar una mesa.
  dineIn(id: 1, label: 'En el local', apiValue: 'dine_in'),

  /// Pedido para llevar; no requiere datos adicionales.
  takeaway(id: 2, label: 'Para llevar', apiValue: 'takeaway'),

  /// Pedido a domicilio; requiere capturar una dirección.
  delivery(id: 3, label: 'Domicilio', apiValue: 'delivery');

  new({required this.id, required this.label, required this.apiValue});

  /// Id numérico usado por los componentes de selección de Temgic UI.
  final int id;

  /// Texto visible en la interfaz.
  final String label;

  /// Valor estable para enviar al backend.
  final String apiValue;

  /// Si el tipo requiere seleccionar una mesa.
  bool get requiresTable => this == SalesOrderType.dineIn;

  /// Si el tipo requiere capturar una dirección.
  bool get requiresAddress => this == SalesOrderType.delivery;

  /// Busca un tipo por su [id].
  static SalesOrderType? fromId(int? id) {
    for (final type in values) {
      if (type.id == id) {
        return type;
      }
    }
    return null;
  }
}
