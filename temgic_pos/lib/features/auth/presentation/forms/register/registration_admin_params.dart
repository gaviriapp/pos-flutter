/// Parámetros del paso 3 del registro.
class RegistrationAdminParams {
  /// Crea los parámetros.
  const new({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.email,
    required this.password,
  });

  /// Nombres del administrador.
  final String firstName;

  /// Apellidos del administrador.
  final String lastName;

  /// Nombre de usuario.
  final String username;

  /// Correo electrónico.
  final String email;

  /// Contraseña de la cuenta.
  final String password;
}
