import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/tm_icon_button.dart';

/// Ítem de un [TmPopupMenuButton].
@immutable
class TmMenuItem<T> {
  const TmMenuItem({required this.value, required this.label, this.icon, this.danger = false, this.enabled = true});

  /// Valor que devuelve el menú al seleccionar el ítem
  final T value;

  /// Texto del ítem
  final String label;

  /// Ícono opcional
  final IconData? icon;

  /// Si es una acción destructiva (color `error`)
  final bool danger;

  /// Si el ítem se puede seleccionar
  final bool enabled;
}

/// Menú de acciones de TEMGIC UI.
///
/// Envuelve `PopupMenuButton` para conservar el posicionamiento y la
/// accesibilidad nativos, con los ítems estilizados por el design system.
///
/// ## Ejemplos:
/// ```dart
/// TmPopupMenuButton<String>(
///   onSelected: (value) {},
///   items: const [
///     TmMenuItem(value: 'edit', label: 'Editar', icon: Icons.edit_outlined),
///     TmMenuItem(value: 'delete', label: 'Eliminar', icon: Icons.delete_outline, danger: true),
///   ],
/// )
///
/// // Trigger custom (no interactivo: el menú maneja el tap)
/// TmPopupMenuButton<String>(
///   child: const Icon(Icons.more_horiz),
///   items: ...,
/// )
/// ```
class TmPopupMenuButton<T> extends StatelessWidget {
  /// Ítems del menú
  final List<TmMenuItem<T>> items;

  /// Callback al seleccionar un ítem
  final ValueChanged<T>? onSelected;

  /// Trigger custom (opcional). No debe tener su propio `onTap`; el menú
  /// maneja el tap.
  final Widget? child;

  /// Ícono del trigger por defecto (se usa si [child] es null)
  final IconData icon;

  /// Tooltip del trigger por defecto
  final String? tooltip;

  /// Desplazamiento del menú
  final Offset offset;

  /// Posición del menú respecto al trigger
  final PopupMenuPosition position;

  /// Si el menú se puede abrir
  final bool enabled;

  const TmPopupMenuButton({
    super.key,
    required this.items,
    this.onSelected,
    this.child,
    this.icon = Icons.more_vert,
    this.tooltip,
    this.offset = Offset.zero,
    this.position = PopupMenuPosition.under,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final trigger = child ?? TmIconButton(icon: icon, tooltip: tooltip, onPressed: enabled ? () {} : null);

    return PopupMenuButton<T>(
      enabled: enabled,
      onSelected: onSelected,
      offset: offset,
      position: position,
      color: colors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TmRadius.md)),
      padding: EdgeInsets.zero,
      itemBuilder: (context) {
        return items.map((item) {
          final textColor = item.enabled ? (item.danger ? colors.error : colors.textPrimary) : colors.textDisabled;
          final iconColor = item.enabled ? (item.danger ? colors.error : colors.iconSecondary) : colors.iconDisabled;

          return PopupMenuItem<T>(
            value: item.value,
            enabled: item.enabled,
            height: 44,
            child: Row(
              children: [
                if (item.icon != null) ...[
                  Icon(item.icon, size: TmSizes.iconMd, color: iconColor),
                  const SizedBox(width: TmSpacing.xs),
                ],
                Flexible(
                  child: Text(item.label, style: tm.textTheme.bodySM.copyWith(color: textColor)),
                ),
              ],
            ),
          );
        }).toList();
      },
      child: IgnorePointer(child: trigger),
    );
  }
}
