import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/users/users_filters.dart';
import 'package:temgic_pos/features/access_control/presentation/widgets/users/users_table.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pestaña de listado de usuarios.
class UsersTab extends StatelessWidget {
  /// Crea la pestaña.
  const new({
    required this.users,
    required this.total,
    required this.allTotal,
    required this.active,
    required this.roleFilterId,
    required this.statusFilterId,
    required this.roles,
    required this.onQueryChanged,
    required this.onRoleChanged,
    required this.onStatusChanged,
    required this.onEdit,
    super.key,
  });

  /// Usuarios visibles.
  final List<AppUserData> users;

  /// Total de usuarios filtrados.
  final int total;

  /// Total de usuarios del negocio.
  final int allTotal;

  /// Usuarios activos filtrados.
  final int active;

  /// Rol seleccionado en el filtro.
  final int roleFilterId;

  /// Estado seleccionado en el filtro.
  final int statusFilterId;

  /// Roles disponibles.
  final List<RoleData> roles;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el rol.
  final ValueChanged<int?> onRoleChanged;

  /// Callback al cambiar el estado.
  final ValueChanged<int?> onStatusChanged;

  /// Callback para editar un usuario.
  final ValueChanged<AppUserData> onEdit;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          UsersFilters(
            total: total,
            active: active,
            roleFilterId: roleFilterId,
            statusFilterId: statusFilterId,
            roles: roles,
            onQueryChanged: onQueryChanged,
            onRoleChanged: onRoleChanged,
            onStatusChanged: onStatusChanged,
          ),
          const SizedBox(height: TmSpacing.md),
          Expanded(
            child: users.isEmpty
                ? const Center(
                    child: TmEmptyState(
                      icon: Icons.people_outline,
                      title: 'Sin usuarios',
                      description: 'No se encontraron usuarios con los filtros actuales.',
                    ),
                  )
                : SingleChildScrollView(
                    child: UsersTable(users: users, roles: roles, onEdit: onEdit),
                  ),
          ),
          const SizedBox(height: TmSpacing.md),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: TmSpacing.md,
            runSpacing: TmSpacing.sm,
            children: [
              Text(
                'Cada usuario utiliza sus propias credenciales de acceso.',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
              Text(
                'Mostrando ${users.length} de $allTotal usuarios',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
