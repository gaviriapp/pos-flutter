/// Estado de configuración de una mesa.
enum TableConfigStatus {
  /// Mesa habilitada para tomar pedidos.
  active,

  /// Mesa deshabilitada.
  inactive,
}

/// Mesa del listado de configuración de mesas.
class TableConfigData {
  /// Crea la mesa.
  const new({required this.id, required this.name, required this.status});

  /// Identificador de la mesa.
  final String id;

  /// Nombre visible.
  final String name;

  /// Estado de configuración.
  final TableConfigStatus status;

  /// Si la mesa está activa.
  bool get isActive => status == TableConfigStatus.active;
}
