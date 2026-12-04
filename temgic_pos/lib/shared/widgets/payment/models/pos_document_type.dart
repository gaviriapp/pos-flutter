/// Tipo de documento para la factura del cliente.
enum PosDocumentType {
  /// Cédula de ciudadanía.
  cc(id: 1, label: 'CC'),

  /// NIT.
  nit(id: 2, label: 'NIT'),

  /// Cédula de extranjería.
  ce(id: 3, label: 'CE'),

  /// Pasaporte.
  passport(id: 4, label: 'Pasaporte');

  new({required this.id, required this.label});

  /// Id numérico para los componentes de selección de Temgic UI.
  final int id;

  /// Texto visible y valor del documento.
  final String label;

  /// Busca un tipo por su [id].
  static PosDocumentType? fromId(int? id) {
    for (final type in values) {
      if (type.id == id) {
        return type;
      }
    }
    return null;
  }
}
