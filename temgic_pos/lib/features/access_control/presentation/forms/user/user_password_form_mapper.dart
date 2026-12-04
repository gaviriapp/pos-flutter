import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/user_password_form_controller.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/user_password_params.dart';

/// Mapper del formulario de cambio de contraseña.
abstract final class UserPasswordFormMapper {
  /// Extrae los params del formulario.
  static UserPasswordParams? fromForm(FormGroup form) {
    final password = (form.control(UserPasswordFormController.passwordControl).value as String? ?? '').trim();
    final confirmation = (form.control(UserPasswordFormController.confirmPasswordControl).value as String? ?? '')
        .trim();

    if (password.isEmpty || password != confirmation) {
      return null;
    }

    return UserPasswordParams(password: password);
  }
}
