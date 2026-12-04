import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/user_password_rules.dart';
import 'package:temgic_pos/features/access_control/presentation/models/user_password_rule.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de cambio de contraseña.
abstract final class UserPasswordFormController {
  /// Nombre del control de la nueva contraseña.
  static const passwordControl = 'password';

  /// Nombre del control de la confirmación.
  static const confirmPasswordControl = 'confirmPassword';

  /// Construye el formulario de cambio de contraseña.
  static FormGroup build() {
    return FormGroup(
      {
        passwordControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
        confirmPasswordControl: FormControl<String>(
          value: '',
          validators: [Validators.delegate(requiredTrimmedValidator)],
        ),
      },
      validators: [Validators.mustMatch(passwordControl, confirmPasswordControl)],
    );
  }

  /// Evalúa las reglas de contraseña configuradas.
  static List<UserPasswordRuleResult> ruleResults(FormGroup form) {
    final password = form.control(passwordControl).value as String? ?? '';
    final confirmation = form.control(confirmPasswordControl).value as String? ?? '';
    return evaluateUserPasswordRules(password: password, confirmation: confirmation);
  }

  /// Indica si el formulario puede guardarse.
  static bool canSubmit(FormGroup form) {
    return form.valid && allUserPasswordRulesValid(ruleResults(form));
  }
}
