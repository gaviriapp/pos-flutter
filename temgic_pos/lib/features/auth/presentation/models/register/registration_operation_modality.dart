/// Modalidad de operación de un establecimiento.
enum RegistrationOperationModality {
  /// Restaurante.
  restaurant(id: 1, label: 'Restaurante'),

  /// Cafetería.
  cafe(id: 2, label: 'Cafetería'),

  /// Comida rápida.
  fastFood(id: 3, label: 'Comida rápida'),

  /// Panadería.
  bakery(id: 4, label: 'Panadería'),

  /// Heladería.
  iceCreamShop(id: 5, label: 'Heladería'),

  /// Otro tipo de establecimiento.
  other(id: 6, label: 'Otro');

  new({required this.id, required this.label});

  /// Identificador usado por los componentes de selección.
  final int id;

  /// Texto visible.
  final String label;

  /// Busca una modalidad por su id.
  static RegistrationOperationModality? fromId(int? id) {
    if (id == null) {
      return null;
    }
    for (final modality in values) {
      if (modality.id == id) {
        return modality;
      }
    }
    return null;
  }
}
