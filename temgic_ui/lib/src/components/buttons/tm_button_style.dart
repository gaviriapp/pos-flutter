import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_radius.dart';
import 'models/tm_button_types.dart';

/// Constructor de [ButtonStyle] compartido por los botones de TEMGIC UI.
///
/// Es interno del paquete: centraliza los colores por variante, los estados
/// hover/pressed/disabled y la forma, para que `TmButton` y `TmIconButton`
/// compartan el mismo look & feel.
class TmButtonStyle {
  TmButtonStyle._();

  /// Color de texto/iconos de la variante (sin estado disabled).
  static Color foregroundFor(TmThemeData tm, TmButtonVariant variant) {
    return switch (variant) {
      TmButtonVariant.primary => tm.colors.onPrimary,
      TmButtonVariant.secondary => tm.colors.onSecondary,
      TmButtonVariant.danger => tm.colors.onError,
      TmButtonVariant.outlined || TmButtonVariant.ghost => tm.colors.primary,
    };
  }

  /// Construye el [ButtonStyle] de la variante y tamaño indicados.
  static ButtonStyle build({
    required TmThemeData tm,
    required TmButtonVariant variant,
    required TmButtonSize size,
    required bool loading,
    required bool circular,
    EdgeInsetsGeometry? padding,
    double radius = TmRadius.sm,
  }) {
    final colors = tm.colors;

    final Color background;
    final Color hoverBackground;
    final Color pressedBackground;
    final Color? borderColor;

    switch (variant) {
      case TmButtonVariant.primary:
        background = colors.primary;
        hoverBackground = colors.primaryHover;
        pressedBackground = colors.primaryPressed;
        borderColor = null;
      case TmButtonVariant.secondary:
        background = colors.secondary;
        hoverBackground = colors.secondaryHover;
        pressedBackground = colors.secondaryPressed;
        borderColor = null;
      case TmButtonVariant.danger:
        background = colors.error;
        hoverBackground = colors.errorHover;
        pressedBackground = colors.errorPressed;
        borderColor = null;
      case TmButtonVariant.outlined:
        background = Colors.transparent;
        hoverBackground = colors.primarySubtle;
        pressedBackground = colors.primarySubtle;
        borderColor = colors.primary;
      case TmButtonVariant.ghost:
        background = Colors.transparent;
        hoverBackground = colors.primarySubtle;
        pressedBackground = colors.primarySubtle;
        borderColor = null;
    }

    final isFilled =
        variant == TmButtonVariant.primary || variant == TmButtonVariant.secondary || variant == TmButtonVariant.danger;

    final disabledBackground = isFilled ? colors.surfaceDisabled : Colors.transparent;

    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          // Mientras carga se mantiene el color de la variante.
          return loading ? background : disabledBackground;
        }
        if (states.contains(WidgetState.pressed)) {
          return pressedBackground;
        }
        if (states.contains(WidgetState.hovered) || states.contains(WidgetState.focused)) {
          return hoverBackground;
        }
        return background;
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled) && !loading) {
          return colors.textDisabled;
        }
        return foregroundFor(tm, variant);
      }),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      elevation: const WidgetStatePropertyAll(0),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      shape: WidgetStatePropertyAll(
        circular ? const CircleBorder() : RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
      ),
      side: borderColor == null
          ? null
          : WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.disabled) && !loading) {
                return BorderSide(color: colors.border, width: 1.5);
              }
              return BorderSide(color: borderColor!, width: 1.5);
            }),
      padding: padding == null ? null : WidgetStatePropertyAll(padding),
      minimumSize: WidgetStatePropertyAll(Size(0, size.height)),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
