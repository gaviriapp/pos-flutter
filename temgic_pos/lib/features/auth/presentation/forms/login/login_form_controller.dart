import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de inicio de sesión.
abstract final class LoginFormController {
  /// Nombre del control de usuario.
  static const usernameControl = 'username';

  /// Nombre del control de contraseña.
  static const passwordControl = 'password';

  /// Nombre del control de recordar sesión.
  static const rememberSessionControl = 'rememberSession';

  /// Construye el formulario de inicio de sesión.
  static FormGroup build() {
    return FormGroup({
      usernameControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
      passwordControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
      rememberSessionControl: FormControl<bool>(value: true),
    });
  }
}
