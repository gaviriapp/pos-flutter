/// Estados posibles de una regla de contraseña.
enum UserPasswordRuleStatus {
  /// La regla todavía no se evaluó porque el campo está vacío.
  pending,

  /// El valor cumple la regla.
  valid,

  /// El valor no cumple la regla.
  invalid,
}

/// Regla de contraseña configurable por cliente.
class UserPasswordRule {
  /// Crea la regla.
  const new({required this.message, required this.validator});

  /// Mensaje que describe el requisito.
  final String message;

  /// Validador que recibe la contraseña y devuelve si cumple la regla.
  final bool Function(String value) validator;
}

/// Resultado de evaluar una regla de contraseña.
class UserPasswordRuleResult {
  /// Crea el resultado.
  const new({required this.message, required this.status});

  /// Mensaje que describe el requisito.
  final String message;

  /// Estado actual de la regla.
  final UserPasswordRuleStatus status;
}
