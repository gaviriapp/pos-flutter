/// Usuario del negocio.
class AppUserData {
  /// Crea el usuario.
  const new({
    required this.id,
    required this.name,
    required this.username,
    required this.roleId,
    required this.isActive,
  });

  /// Identificador del usuario.
  final String id;

  /// Nombre completo.
  final String name;

  /// Nombre de usuario para iniciar sesión.
  final String username;

  /// Rol asignado.
  final String roleId;

  /// Si el usuario está activo.
  final bool isActive;
}
