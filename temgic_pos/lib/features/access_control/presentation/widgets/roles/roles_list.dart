import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel izquierdo con búsqueda y listado de roles.
class RolesList extends StatelessWidget {
  /// Crea la lista.
  const new({
    required this.roles,
    required this.users,
    required this.selectedRoleId,
    required this.allPermissionsCount,
    required this.onSelectRole,
    required this.onQueryChanged,
    super.key,
  });

  /// Roles visibles.
  final List<RoleData> roles;

  /// Usuarios del negocio.
  final List<AppUserData> users;

  /// Rol seleccionado.
  final String selectedRoleId;

  /// Total de permisos disponibles.
  final int allPermissionsCount;

  /// Callback al seleccionar un rol.
  final ValueChanged<RoleData> onSelectRole;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  @override
  Widget build(BuildContext context) {
    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TmSearchBar(
            hint: 'Buscar roles...',
            debounce: const Duration(milliseconds: 150),
            onQueryChanged: onQueryChanged,
          ),
          const SizedBox(height: TmSpacing.md),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                if (roles.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: TmSpacing.lg),
                    child: TmEmptyState(
                      icon: Icons.admin_panel_settings_outlined,
                      title: 'Sin roles',
                      description: 'No encontramos roles con ese criterio.',
                    ),
                  )
                else
                  for (var index = 0; index < roles.length; index++) ...[
                    if (index > 0) const SizedBox(height: TmSpacing.sm),
                    _RoleCard(
                      role: roles[index],
                      userCount: _userCountFor(roles[index]),
                      fullAccess: _hasFullAccess(roles[index]),
                      selected: roles[index].id == selectedRoleId,
                      onTap: () => onSelectRole(roles[index]),
                    ),
                  ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  int _userCountFor(RoleData role) {
    return users.where((user) => user.roleId == role.id).length;
  }

  bool _hasFullAccess(RoleData role) {
    return allPermissionsCount > 0 && role.permissionIds.length >= allPermissionsCount;
  }
}

class _RoleCard extends StatelessWidget {
  const new({
    required this.role,
    required this.userCount,
    required this.fullAccess,
    required this.selected,
    required this.onTap,
  });

  final RoleData role;
  final int userCount;
  final bool fullAccess;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final userLabel = userCount == 1 ? 'usuario' : 'usuarios';

    return TmCard(
      variant: TmCardVariant.outlined,
      selected: selected,
      onTap: onTap,
      padding: const EdgeInsets.all(TmSpacing.sm),
      child: Row(
        children: [
          Container(
            width: TmSizes.controlLg,
            height: TmSizes.controlLg,
            decoration: BoxDecoration(color: colors.primarySubtle, borderRadius: BorderRadius.circular(TmRadius.sm)),
            child: Icon(Icons.badge_outlined, size: TmSizes.iconMd, color: colors.primary),
          ),
          const SizedBox(width: TmSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  role.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
                ),
                const SizedBox(height: TmSpacing.xxs),
                if (fullAccess)
                  const TmBadge(label: 'Acceso completo', variant: TmBadgeVariant.success, style: TmBadgeStyle.soft)
                else
                  Row(
                    children: [
                      TmBadge.count(label: '$userCount', variant: TmBadgeVariant.neutral, style: TmBadgeStyle.soft),
                      const SizedBox(width: TmSpacing.xxs),
                      Text(userLabel, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
