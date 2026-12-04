/// Método de pago disponible en el checkout.
enum PosPaymentMethod {
  /// Pago en efectivo.
  cash(id: 1, label: 'Efectivo', apiValue: 'cash'),

  /// Pago por transferencia.
  transfer(id: 2, label: 'Transferencia', apiValue: 'transfer');

  new({required this.id, required this.label, required this.apiValue});

  /// Id numérico para los componentes de selección de Temgic UI.
  final int id;

  /// Texto visible en la interfaz.
  final String label;

  /// Valor estable para el backend.
  final String apiValue;

  /// Busca un método por su [id].
  static PosPaymentMethod? fromId(int? id) {
    for (final method in values) {
      if (method.id == id) {
        return method;
      }
    }
    return null;
  }
}
