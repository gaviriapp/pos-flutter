/// Rol de acceso del negocio.
class RoleData {
  /// Crea el rol.
  const new({required this.id, required this.name, required this.permissionIds});

  /// Identificador del rol.
  final String id;

  /// Nombre visible.
  final String name;

  /// Permisos asignados al rol.
  final Set<String> permissionIds;

  /// Crea una copia con los permisos indicados.
  RoleData copyWith({Set<String>? permissionIds}) {
    return RoleData(id: id, name: name, permissionIds: permissionIds ?? this.permissionIds);
  }
}
