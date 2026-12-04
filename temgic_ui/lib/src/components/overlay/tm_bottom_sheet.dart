import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';

/// Acción de un bottom sheet de acciones ([TmBottomSheet.actions]).
@immutable
class TmSheetAction<T> {
  const TmSheetAction({required this.value, required this.label, this.icon, this.danger = false, this.enabled = true});

  /// Valor que devuelve el sheet al seleccionar la acción
  final T value;

  /// Texto de la acción
  final String label;

  /// Ícono opcional
  final IconData? icon;

  /// Si es una acción destructiva (color `error`)
  final bool danger;

  /// Si la acción se puede seleccionar
  final bool enabled;
}

/// Bottom sheets de TEMGIC UI.
///
/// ## Ejemplos:
/// ```dart
/// final value = await TmBottomSheet.show<String>(
///   context,
///   title: 'Ciudades',
///   child: ...,
/// );
///
/// final action = await TmBottomSheet.actions<String>(
///   context,
///   title: 'Acciones',
///   actions: [
///     TmSheetAction(value: 'edit', label: 'Editar', icon: Icons.edit_outlined),
///     TmSheetAction(value: 'delete', label: 'Eliminar', icon: Icons.delete_outline, danger: true),
///   ],
/// );
/// ```
abstract final class TmBottomSheet {
  /// Muestra un bottom sheet estilizado con el tema activo.
  static Future<T?> show<T>(
    BuildContext context, {
    String? title,
    Widget? child,
    bool showCloseButton = true,
    bool isScrollControlled = true,
    bool useSafeArea = true,
    bool showDragHandle = true,
  }) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final hasTitle = title != null && title.isNotEmpty;

    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      useSafeArea: useSafeArea,
      showDragHandle: showDragHandle,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(TmRadius.lg))),
      builder: (sheetContext) {
        return SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasTitle) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.xs, TmSpacing.sm, TmSpacing.sm),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(title, style: tm.textTheme.subheadingSM.copyWith(color: colors.textPrimary)),
                      ),
                      if (showCloseButton)
                        IconButton(
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          icon: Icon(Icons.close, color: colors.iconSecondary),
                          tooltip: 'Cerrar',
                        ),
                    ],
                  ),
                ),
                Divider(height: 1, color: colors.divider),
              ],
              Flexible(child: child ?? const SizedBox.shrink()),
            ],
          ),
        );
      },
    );
  }

  /// Bottom sheet con una lista de acciones.
  static Future<T?> actions<T>(BuildContext context, {String? title, required List<TmSheetAction<T>> actions}) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return show<T>(
      context,
      title: title,
      child: ListView.builder(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(vertical: TmSpacing.xs),
        itemCount: actions.length,
        itemBuilder: (context, index) {
          final action = actions[index];
          final color = action.enabled ? (action.danger ? colors.error : colors.textPrimary) : colors.textDisabled;

          return ListTile(
            enabled: action.enabled,
            leading: action.icon == null
                ? null
                : Icon(
                    action.icon,
                    size: TmSizes.iconMd,
                    color: action.enabled ? (action.danger ? colors.error : colors.iconSecondary) : colors.iconDisabled,
                  ),
            title: Text(action.label, style: tm.textTheme.bodyRegular.copyWith(color: color)),
            onTap: action.enabled ? () => Navigator.of(context).pop(action.value) : null,
          );
        },
      ),
    );
  }
}
