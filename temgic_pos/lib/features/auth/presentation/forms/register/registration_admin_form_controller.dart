import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario del paso 3 del registro.
abstract final class RegistrationAdminFormController {
  /// Nombre del control de los nombres.
  static const firstNameControl = 'firstName';

  /// Nombre del control de los apellidos.
  static const lastNameControl = 'lastName';

  /// Nombre del control del nombre de usuario.
  static const usernameControl = 'username';

  /// Nombre del control del correo electrónico.
  static const emailControl = 'email';

  /// Nombre del control de la contraseña.
  static const passwordControl = 'password';

  /// Nombre del control de la confirmación de contraseña.
  static const confirmPasswordControl = 'confirmPassword';

  /// Construye el formulario del paso 3.
  static FormGroup build() {
    return FormGroup(
      {
        firstNameControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
        lastNameControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
        usernameControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
        emailControl: FormControl<String>(
          value: '',
          validators: [Validators.delegate(requiredTrimmedValidator), Validators.email],
        ),
        passwordControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
        confirmPasswordControl: FormControl<String>(
          value: '',
          validators: [Validators.delegate(requiredTrimmedValidator)],
        ),
      },
      validators: [Validators.mustMatch(passwordControl, confirmPasswordControl)],
    );
  }
}
