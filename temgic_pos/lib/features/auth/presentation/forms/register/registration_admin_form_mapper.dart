import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_admin_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_admin_params.dart';

/// Mapper del formulario del paso 3 del registro.
abstract final class RegistrationAdminFormMapper {
  /// Construye los parámetros a partir del formulario.
  static RegistrationAdminParams? fromForm(FormGroup form) {
    final firstName = (form.control(RegistrationAdminFormController.firstNameControl).value as String?)?.trim() ?? '';
    final lastName = (form.control(RegistrationAdminFormController.lastNameControl).value as String?)?.trim() ?? '';
    final username = (form.control(RegistrationAdminFormController.usernameControl).value as String?)?.trim() ?? '';
    final email = (form.control(RegistrationAdminFormController.emailControl).value as String?)?.trim() ?? '';
    final password = form.control(RegistrationAdminFormController.passwordControl).value as String? ?? '';
    final confirmPassword = form.control(RegistrationAdminFormController.confirmPasswordControl).value as String? ?? '';

    if (firstName.isEmpty || lastName.isEmpty || username.isEmpty || email.isEmpty || password.isEmpty) {
      return null;
    }
    if (password != confirmPassword) {
      return null;
    }

    return RegistrationAdminParams(
      firstName: firstName,
      lastName: lastName,
      username: username,
      email: email,
      password: password,
    );
  }
}
