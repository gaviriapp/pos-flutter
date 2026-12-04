import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de usuario.
abstract final class UserFormController {
  /// Nombre del control del nombre completo.
  static const nameControl = 'name';

  /// Nombre del control del usuario.
  static const usernameControl = 'username';

  /// Nombre del control de la contraseña.
  static const passwordControl = 'password';

  /// Nombre del control del rol.
  static const roleControl = 'role';

  /// Nombre del control del estado.
  static const activeControl = 'active';

  /// Construye el formulario de usuario.
  static FormGroup build({required List<RoleData> roles, AppUserData? user, String? initialRoleId}) {
    final isEditing = user != null;
    final targetRoleId = user?.roleId ?? initialRoleId ?? (roles.isEmpty ? null : roles.first.id);

    return FormGroup({
      nameControl: FormControl<String>(
        value: user?.name ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      usernameControl: FormControl<String>(
        value: user?.username ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      if (!isEditing)
        passwordControl: FormControl<String>(value: '', validators: [Validators.delegate(requiredTrimmedValidator)]),
      roleControl: FormControl<int>(value: roleOptionId(roles, targetRoleId), validators: [Validators.required]),
      activeControl: FormControl<bool>(value: user?.isActive ?? true),
    });
  }

  /// Devuelve el id de opción del dropdown para [roleId].
  static int? roleOptionId(List<RoleData> roles, String? roleId) {
    if (roleId == null) {
      return null;
    }
    for (var index = 0; index < roles.length; index++) {
      if (roles[index].id == roleId) {
        return index + 1;
      }
    }
    return null;
  }
}
