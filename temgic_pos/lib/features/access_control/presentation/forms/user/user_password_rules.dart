import 'package:temgic_pos/features/access_control/presentation/models/user_password_rule.dart';

/// Reglas de contraseña configuradas para el cliente.
///
/// Por defecto no hay restricciones adicionales: solo se valida que las
/// contraseñas coincidan. Para agregar restricciones, añade reglas aquí:
///
/// ```dart
/// final List<UserPasswordRule> userPasswordRules = [
///   UserPasswordRule(message: 'Mínimo 8 caracteres', validator: (value) => value.length >= 8),
///   UserPasswordRule(message: 'Al menos una mayúscula', validator: (value) => RegExp(r'[A-Z]').hasMatch(value)),
///   UserPasswordRule(message: 'Al menos una minúscula', validator: (value) => RegExp(r'[a-z]').hasMatch(value)),
///   UserPasswordRule(message: 'Al menos un número', validator: (value) => RegExp(r'[0-9]').hasMatch(value)),
///   UserPasswordRule(
///     message: 'Al menos un carácter especial',
///     validator: (value) => RegExp(r'''[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>/?]''').hasMatch(value),
///   ),
/// ];
/// ```
final List<UserPasswordRule> userPasswordRules = [];

/// Evalúa las reglas configuradas y la coincidencia de la contraseña.
List<UserPasswordRuleResult> evaluateUserPasswordRules({required String password, required String confirmation}) {
  return [
    for (final rule in userPasswordRules)
      UserPasswordRuleResult(message: rule.message, status: _evaluateRule(rule, password)),
    UserPasswordRuleResult(
      message: 'Las contraseñas deben coincidir',
      status: _evaluateConfirmation(password: password, confirmation: confirmation),
    ),
  ];
}

/// Indica si todas las reglas se cumplen.
bool allUserPasswordRulesValid(List<UserPasswordRuleResult> results) {
  return results.isNotEmpty && results.every((result) => result.status == UserPasswordRuleStatus.valid);
}

UserPasswordRuleStatus _evaluateRule(UserPasswordRule rule, String password) {
  if (password.isEmpty) {
    return UserPasswordRuleStatus.pending;
  }
  return rule.validator(password) ? UserPasswordRuleStatus.valid : UserPasswordRuleStatus.invalid;
}

UserPasswordRuleStatus _evaluateConfirmation({required String password, required String confirmation}) {
  if (password.isEmpty || confirmation.isEmpty) {
    return UserPasswordRuleStatus.pending;
  }
  return password == confirmation ? UserPasswordRuleStatus.valid : UserPasswordRuleStatus.invalid;
}
