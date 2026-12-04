import 'package:flutter/material.dart';
import 'package:temgic_pos/features/access_control/presentation/models/permission_data.dart';
import 'package:temgic_pos/features/access_control/presentation/models/role_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel de permisos del rol seleccionado.
class RolePermissionsPanel extends StatelessWidget {
  /// Crea el panel.
  const new({
    required this.role,
    required this.permissionGroups,
    required this.onTogglePermission,
    required this.onDiscard,
    required this.onSave,
    super.key,
  });

  /// Rol seleccionado.
  final RoleData role;

  /// Grupos de permisos disponibles.
  final List<PermissionGroupData> permissionGroups;

  /// Callback al cambiar un permiso.
  final void Function(String permissionId, {required bool enabled}) onTogglePermission;

  /// Callback al descartar cambios.
  final VoidCallback onDiscard;

  /// Callback al guardar permisos.
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Permisos de ${role.name}',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          'Los cambios se aplican a todos los usuarios con este rol.',
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: TmSpacing.md),
        Expanded(
          child: SingleChildScrollView(
            child: TmAccordion(
              allowMultiple: true,
              initiallyExpanded: {for (var index = 0; index < permissionGroups.length && index < 2; index++) index},
              items: [
                for (final group in permissionGroups)
                  TmAccordionItem(
                    title: group.name,
                    collapsedTrailing: _GroupStatus(
                      selectedCount: _selectedCount(group),
                      totalCount: group.permissions.length,
                    ),
                    content: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (var index = 0; index < group.permissions.length; index++) ...[
                          if (index > 0) const SizedBox(height: TmSpacing.xs),
                          _PermissionCheckbox(
                            permission: group.permissions[index],
                            checked: role.permissionIds.contains(group.permissions[index].id),
                            onChanged: (enabled) => onTogglePermission(group.permissions[index].id, enabled: enabled),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        Divider(height: TmSpacing.xl, color: colors.divider),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: TmSpacing.md,
          runSpacing: TmSpacing.sm,
          children: [
            TmButton(label: 'Descartar cambios', variant: TmButtonVariant.outlined, onPressed: onDiscard),
            TmButton(label: 'Guardar permisos', onPressed: onSave),
          ],
        ),
      ],
    );
  }

  int _selectedCount(PermissionGroupData group) {
    return group.permissions.where((permission) => role.permissionIds.contains(permission.id)).length;
  }
}

class _PermissionCheckbox extends StatelessWidget {
  const new({required this.permission, required this.checked, required this.onChanged});

  final PermissionData permission;
  final bool checked;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return TmCheckbox(value: checked, label: permission.name, onChanged: (value) => onChanged(value ?? false));
  }
}

class _GroupStatus extends StatelessWidget {
  const new({required this.selectedCount, required this.totalCount});

  final int selectedCount;
  final int totalCount;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final String label;
    if (selectedCount == 0) {
      label = 'Sin acceso';
    } else if (selectedCount >= totalCount) {
      label = 'Acceso completo';
    } else {
      label = 'Acceso limitado';
    }

    return Text(label, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary));
  }
}
