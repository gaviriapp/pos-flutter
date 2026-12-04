import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/models/app_user_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla del listado de usuarios.
class UsersTable extends StatelessWidget {
  /// Crea la tabla.
  const new({required this.users, required this.roles, required this.onEdit, super.key});

  /// Usuarios visibles.
  final List<AppUserData> users;

  /// Roles disponibles.
  final List<RoleData> roles;

  /// Callback para editar un usuario.
  final ValueChanged<AppUserData> onEdit;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return TmTable(
      columns: const [
        TmTableColumn(label: 'Nombre', flex: 3),
        TmTableColumn(label: 'Usuario', flex: 2),
        TmTableColumn(label: 'Rol', flex: 2),
        TmTableColumn(label: 'Estado', flex: 2),
        TmTableColumn(label: '', flex: 2, alignment: Alignment.centerRight),
      ],
      rows: [
        for (final user in users)
          TmTableRow(
            cells: [
              Text(
                user.name,
                style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              Text(user.username, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
              Text(_roleName(user.roleId), style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
              Align(
                alignment: Alignment.centerLeft,
                child: TmBadge(
                  label: user.isActive ? 'Activo' : 'Inactivo',
                  variant: user.isActive ? TmBadgeVariant.success : TmBadgeVariant.neutral,
                  style: TmBadgeStyle.soft,
                  showDot: true,
                ),
              ),
              TmButton(
                label: 'Editar',
                size: TmButtonSize.small,
                borderRadius: TmRadius.full,
                onPressed: () => onEdit(user),
              ),
            ],
          ),
      ],
    );
  }

  String _roleName(String roleId) {
    for (final role in roles) {
      if (role.id == roleId) {
        return role.name;
      }
    }
    return '—';
  }
}
