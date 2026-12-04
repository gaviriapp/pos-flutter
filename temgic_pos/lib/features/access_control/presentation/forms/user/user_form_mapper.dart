import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/user_form_controller.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/user_params.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';

/// Mapper del formulario de usuario.
abstract final class UserFormMapper {
  /// Extrae los params del formulario.
  static UserParams? fromForm(FormGroup form, {required List<RoleData> roles}) {
    final name = (form.control(UserFormController.nameControl).value as String? ?? '').trim();
    final username = (form.control(UserFormController.usernameControl).value as String? ?? '').trim();
    final password = form.contains(UserFormController.passwordControl)
        ? (form.control(UserFormController.passwordControl).value as String? ?? '').trim()
        : '';
    final roleId = _roleIdFor(roles, form.control(UserFormController.roleControl).value as int?);

    if (name.isEmpty || username.isEmpty || roleId == null) {
      return null;
    }

    return UserParams(
      name: name,
      username: username,
      password: password.isEmpty ? null : password,
      roleId: roleId,
      isActive: form.control(UserFormController.activeControl).value as bool? ?? true,
    );
  }

  static String? _roleIdFor(List<RoleData> roles, int? optionId) {
    if (optionId == null) {
      return null;
    }
    final index = optionId - 1;
    if (index < 0 || index >= roles.length) {
      return null;
    }
    return roles[index].id;
  }
}
