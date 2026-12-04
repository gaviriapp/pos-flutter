import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';

/// Chip de filtro de TEMGIC UI.
///
/// Envuelve el `FilterChip` de Flutter con el estilo del design system.
///
/// ## Ejemplo:
/// ```dart
/// TmFilterChip(
///   label: 'Disponibles',
///   selected: true,
///   onSelected: (selected) {},
///   onDeleted: () {},
/// )
/// ```
class TmFilterChip extends StatelessWidget {
  /// Texto del chip
  final String label;

  /// Si está seleccionado
  final bool selected;

  /// Callback al seleccionar/deseleccionar
  final ValueChanged<bool>? onSelected;

  /// Callback al quitar el chip (muestra la X)
  final VoidCallback? onDeleted;

  /// Ícono opcional a la izquierda
  final IconData? icon;

  /// Si está habilitado
  final bool enabled;

  const TmFilterChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onSelected,
    this.onDeleted,
    this.icon,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final labelColor = !enabled
        ? colors.textDisabled
        : selected
        ? colors.primary
        : colors.textSecondary;

    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: enabled && onSelected != null ? (value) => onSelected!(value) : null,
      onDeleted: enabled ? onDeleted : null,
      avatar: icon == null || selected ? null : Icon(icon, size: 18, color: colors.iconSecondary),
      checkmarkColor: colors.primary,
      backgroundColor: colors.surface,
      selectedColor: colors.primarySubtle,
      disabledColor: colors.surfaceDisabled,
      side: BorderSide(
        color: !enabled
            ? colors.borderSubtle
            : selected
            ? colors.primary
            : colors.border,
      ),
      labelStyle: tm.textTheme.bodySM.copyWith(color: labelColor),
      deleteIconColor: colors.iconSecondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TmRadius.full)),
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs, vertical: TmSpacing.xxs),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.compact,
    );
  }
}
