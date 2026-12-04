/// Método de pago de la configuración.
class PaymentMethodConfigData {
  /// Crea el método.
  const new({required this.id, required this.name, required this.isActive});

  /// Identificador del método.
  final String id;

  /// Nombre visible.
  final String name;

  /// Si el método está activo.
  final bool isActive;

  /// Crea una copia con el estado indicado.
  PaymentMethodConfigData copyWith({bool? isActive}) {
    return PaymentMethodConfigData(id: id, name: name, isActive: isActive ?? this.isActive);
  }
}
