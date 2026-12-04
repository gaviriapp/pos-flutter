/// Parámetros capturados en el formulario de usuario.
class UserParams {
  /// Crea los params.
  const new({required this.name, required this.username, required this.roleId, required this.isActive, this.password});

  /// Nombre completo.
  final String name;

  /// Nombre de usuario.
  final String username;

  /// Contraseña inicial al crear el usuario.
  final String? password;

  /// Rol asignado.
  final String roleId;

  /// Si el usuario está activo.
  final bool isActive;
}
