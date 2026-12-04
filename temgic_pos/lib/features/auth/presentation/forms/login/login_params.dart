/// Parámetros del inicio de sesión.
class LoginParams {
  /// Crea los parámetros.
  const new({required this.username, required this.password, required this.rememberSession});

  /// Usuario ingresado.
  final String username;

  /// Contraseña ingresada.
  final String password;

  /// Si se debe recordar la sesión.
  final bool rememberSession;
}
