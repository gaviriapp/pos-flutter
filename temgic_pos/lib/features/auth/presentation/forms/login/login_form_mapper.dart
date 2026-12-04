import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/login/login_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/forms/login/login_params.dart';

/// Mapper del formulario de inicio de sesión.
abstract final class LoginFormMapper {
  /// Construye los parámetros a partir del formulario.
  static LoginParams? fromForm(FormGroup form) {
    final username = (form.control(LoginFormController.usernameControl).value as String?)?.trim() ?? '';
    final password = form.control(LoginFormController.passwordControl).value as String? ?? '';
    final rememberSession = form.control(LoginFormController.rememberSessionControl).value as bool? ?? false;

    if (username.isEmpty || password.isEmpty) {
      return null;
    }

    return LoginParams(username: username, password: password, rememberSession: rememberSession);
  }
}
