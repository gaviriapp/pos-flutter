/// Permiso individual de un grupo.
class PermissionData {
  /// Crea el permiso.
  const new({required this.id, required this.name});

  /// Identificador del permiso.
  final String id;

  /// Texto visible.
  final String name;
}

/// Grupo de permisos.
class PermissionGroupData {
  /// Crea el grupo.
  const new({required this.id, required this.name, required this.permissions});

  /// Identificador del grupo.
  final String id;

  /// Nombre del grupo.
  final String name;

  /// Permisos que pertenecen al grupo.
  final List<PermissionData> permissions;
}
