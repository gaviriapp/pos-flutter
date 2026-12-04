import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Filtros y resumen del listado de usuarios.
class UsersFilters extends StatelessWidget {
  /// Crea los filtros.
  const new({
    required this.total,
    required this.active,
    required this.roleFilterId,
    required this.statusFilterId,
    required this.roles,
    required this.onQueryChanged,
    required this.onRoleChanged,
    required this.onStatusChanged,
    super.key,
  });

  /// Total de usuarios visibles.
  final int total;

  /// Usuarios activos visibles.
  final int active;

  /// Rol seleccionado.
  final int roleFilterId;

  /// Estado seleccionado.
  final int statusFilterId;

  /// Roles disponibles.
  final List<RoleData> roles;

  /// Callback al cambiar la búsqueda.
  final ValueChanged<String> onQueryChanged;

  /// Callback al cambiar el rol.
  final ValueChanged<int?> onRoleChanged;

  /// Callback al cambiar el estado.
  final ValueChanged<int?> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final usersLabel = total == 1 ? '1 usuario' : '$total usuarios';
    final activeLabel = active == 1 ? '1 activo' : '$active activos';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Buscar', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary)),
              const SizedBox(height: TmSpacing.xxs),
              TmSearchBar(
                hint: 'Buscar por nombre o usuario...',
                debounce: const Duration(milliseconds: 150),
                onQueryChanged: onQueryChanged,
              ),
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TmDropdown(
                  labelText: 'Rol',
                  hint: 'Todos los roles',
                  items: [
                    const TmSelectItem(id: 0, name: 'Todos los roles'),
                    for (var index = 0; index < roles.length; index++)
                      TmSelectItem(id: index + 1, name: roles[index].name),
                  ],
                  value: roleFilterId,
                  onChanged: onRoleChanged,
                ),
              ),
              const SizedBox(width: TmSpacing.md),
              Expanded(
                child: TmDropdown(
                  labelText: 'Estado',
                  hint: 'Todos los estados',
                  items: const [
                    TmSelectItem(id: 0, name: 'Todos los estados'),
                    TmSelectItem(id: 1, name: 'Activos'),
                    TmSelectItem(id: 2, name: 'Inactivos'),
                  ],
                  value: statusFilterId,
                  onChanged: onStatusChanged,
                ),
              ),
              const SizedBox(width: TmSpacing.md),
              Text('$usersLabel · $activeLabel', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
            ],
          ),
        ),
      ],
    );
  }
}
