import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/permission_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/roles/role_permissions_panel.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/roles/roles_list.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pestaña de roles y permisos.
class RolesTab extends StatelessWidget {
  /// Crea la pestaña.
  const new({
    required this.roles,
    required this.users,
    required this.permissionGroups,
    required this.selectedRoleId,
    required this.roleQuery,
    required this.onSelectRole,
    required this.onRoleQueryChanged,
    required this.onTogglePermission,
    required this.onDiscard,
    required this.onSave,
    super.key,
  });

  /// Roles disponibles.
  final List<RoleData> roles;

  /// Usuarios del negocio.
  final List<AppUserData> users;

  /// Grupos de permisos.
  final List<PermissionGroupData> permissionGroups;

  /// Rol seleccionado.
  final String selectedRoleId;

  /// Búsqueda de roles.
  final String roleQuery;

  /// Callback al seleccionar un rol.
  final ValueChanged<RoleData> onSelectRole;

  /// Callback al cambiar la búsqueda de roles.
  final ValueChanged<String> onRoleQueryChanged;

  /// Callback al cambiar un permiso.
  final void Function(String permissionId, {required bool enabled}) onTogglePermission;

  /// Callback al descartar los cambios.
  final VoidCallback onDiscard;

  /// Callback al guardar los permisos.
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    if (roles.isEmpty) {
      return const ContentPanel(
        child: Center(
          child: TmEmptyState(
            icon: Icons.admin_panel_settings_outlined,
            title: 'Sin roles',
            description: 'Crea un rol para configurar permisos.',
          ),
        ),
      );
    }

    final query = roleQuery.trim().toLowerCase();
    final filteredRoles = query.isEmpty
        ? roles
        : roles.where((role) => role.name.toLowerCase().contains(query)).toList();

    RoleData selectedRole = roles.first;
    for (final role in roles) {
      if (role.id == selectedRoleId) {
        selectedRole = role;
        break;
      }
    }

    final allPermissionsCount = permissionGroups.fold<int>(0, (count, group) => count + group.permissions.length);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 360,
          child: RolesList(
            roles: filteredRoles,
            users: users,
            selectedRoleId: selectedRole.id,
            allPermissionsCount: allPermissionsCount,
            onSelectRole: onSelectRole,
            onQueryChanged: onRoleQueryChanged,
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        Expanded(
          child: ContentPanel(
            child: RolePermissionsPanel(
              role: selectedRole,
              permissionGroups: permissionGroups,
              onTogglePermission: onTogglePermission,
              onDiscard: onDiscard,
              onSave: onSave,
            ),
          ),
        ),
      ],
    );
  }
}
