import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/forms/user/user_password_params.dart';
import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/mock_access_control_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/permission_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/roles/roles_tab.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/users/user_form_dialog.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/users/users_tab.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pestañas de usuarios y permisos.
enum AccessControlTab { users, roles }

/// Usuarios y permisos.
class UsersPermissionsPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsUsersPermissions';

  /// Creates the [UsersPermissionsPage].
  const new({super.key});

  @override
  State<UsersPermissionsPage> createState() => _UsersPermissionsPageState();
}

class _UsersPermissionsPageState extends State<UsersPermissionsPage> {
  final List<AppUserData> _users = [...mockAppUsers];
  final List<RoleData> _roles = [...mockRoles];
  final List<PermissionGroupData> _permissionGroups = mockPermissionGroups;
  final Set<String> _passwordUpdatedUserIds = {};
  late final Map<String, Set<String>> _savedPermissions = {
    for (final role in mockRoles) role.id: {...role.permissionIds},
  };

  AccessControlTab _tab = AccessControlTab.users;
  String _selectedRoleId = mockSelectedRoleId;
  String _roleQuery = '';
  String _query = '';
  int _roleFilterId = 0;
  int _statusFilterId = 0;

  List<AppUserData> get _filteredUsers {
    final query = _query.trim().toLowerCase();
    final roleId = _roleFilterId == 0 ? null : _roles[_roleFilterId - 1].id;
    return _users.where((user) {
      final matchesQuery =
          query.isEmpty || user.name.toLowerCase().contains(query) || user.username.toLowerCase().contains(query);
      final matchesRole = roleId == null || user.roleId == roleId;
      final matchesStatus = switch (_statusFilterId) {
        1 => user.isActive,
        2 => !user.isActive,
        _ => true,
      };
      return matchesQuery && matchesRole && matchesStatus;
    }).toList();
  }

  void _onQueryChanged(String query) {
    setState(() => _query = query);
  }

  void _onRoleChanged(int? id) {
    setState(() => _roleFilterId = id ?? 0);
  }

  void _onStatusChanged(int? id) {
    setState(() => _statusFilterId = id ?? 0);
  }

  Future<void> _openCreateUser() async {
    final params = await UserFormDialog.show(context, roles: _roles, initialRoleId: _selectedRoleId);
    if (!mounted || params == null) {
      return;
    }

    setState(() {
      _users.add(
        AppUserData(
          id: 'u${DateTime.now().microsecondsSinceEpoch}',
          name: params.name,
          username: params.username,
          roleId: params.roleId,
          isActive: params.isActive,
        ),
      );
    });
    _showMessage('Usuario creado.');
  }

  Future<void> _openEditUser(AppUserData user) async {
    final params = await UserFormDialog.show(
      context,
      roles: _roles,
      user: user,
      passwordUpdated: _passwordUpdatedUserIds.contains(user.id),
      onPasswordSaved: (params) => _onPasswordSaved(user, params),
    );
    if (!mounted || params == null) {
      return;
    }

    setState(() {
      final index = _users.indexWhere((item) => item.id == user.id);
      if (index < 0) {
        return;
      }
      _users[index] = AppUserData(
        id: user.id,
        name: params.name,
        username: params.username,
        roleId: params.roleId,
        isActive: params.isActive,
      );
    });
    _showMessage('Usuario actualizado.');
  }

  void _onPasswordSaved(AppUserData user, UserPasswordParams params) {
    // TODO(api): persistir params.password con el caso de uso correspondiente.
    setState(() => _passwordUpdatedUserIds.add(user.id));
  }

  void _togglePermission(String permissionId, {required bool enabled}) {
    setState(() {
      final index = _roles.indexWhere((role) => role.id == _selectedRoleId);
      if (index < 0) {
        return;
      }
      final role = _roles[index];
      final permissionIds = {...role.permissionIds};
      enabled ? permissionIds.add(permissionId) : permissionIds.remove(permissionId);
      _roles[index] = role.copyWith(permissionIds: permissionIds);
    });
  }

  void _discardPermissions() {
    final saved = _savedPermissions[_selectedRoleId];
    if (saved == null) {
      return;
    }
    final index = _roles.indexWhere((role) => role.id == _selectedRoleId);
    if (index < 0) {
      return;
    }

    setState(() => _roles[index] = _roles[index].copyWith(permissionIds: {...saved}));
    _showMessage('Cambios descartados.');
  }

  void _savePermissions() {
    final index = _roles.indexWhere((role) => role.id == _selectedRoleId);
    if (index < 0) {
      return;
    }
    final role = _roles[index];
    _savedPermissions[role.id] = {...role.permissionIds};
    _showMessage('Permisos de ${role.name} guardados.');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final filteredUsers = _filteredUsers;
    final activeCount = filteredUsers.where((user) => user.isActive).length;

    return SettingsPageLayout(
      title: 'Usuarios y permisos',
      description: 'Administra quién puede acceder y qué puede hacer en tu negocio.',
      trailing: _tab == AccessControlTab.users
          ? TmButton(label: 'Crear usuario', prefixIcon: const Icon(Icons.add), onPressed: _openCreateUser)
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TmTabs(
            items: const [
              TmNavigationItem(label: 'Usuarios'),
              TmNavigationItem(label: 'Roles y permisos'),
            ],
            selectedIndex: _tab.index,
            onChanged: (index) => setState(() => _tab = AccessControlTab.values[index]),
            scrollable: true,
          ),
          const SizedBox(height: TmSpacing.lg),
          Expanded(
            child: switch (_tab) {
              AccessControlTab.users => UsersTab(
                users: filteredUsers,
                total: filteredUsers.length,
                allTotal: _users.length,
                active: activeCount,
                roleFilterId: _roleFilterId,
                statusFilterId: _statusFilterId,
                roles: _roles,
                onQueryChanged: _onQueryChanged,
                onRoleChanged: _onRoleChanged,
                onStatusChanged: _onStatusChanged,
                onEdit: _openEditUser,
              ),
              AccessControlTab.roles => RolesTab(
                roles: _roles,
                users: _users,
                permissionGroups: _permissionGroups,
                selectedRoleId: _selectedRoleId,
                roleQuery: _roleQuery,
                onSelectRole: (role) => setState(() => _selectedRoleId = role.id),
                onRoleQueryChanged: (query) => setState(() => _roleQuery = query),
                onTogglePermission: _togglePermission,
                onDiscard: _discardPermissions,
                onSave: _savePermissions,
              ),
            },
          ),
        ],
      ),
    );
  }
}
