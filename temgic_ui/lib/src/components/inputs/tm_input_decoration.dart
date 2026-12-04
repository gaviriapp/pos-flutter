import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';

/// Configuración centralizada de estilos para todos los inputs de TEMGIC UI.
///
/// Esta clase proporciona una decoración consistente basada en el diseño
/// de Figma, asegurando que todos los inputs compartan el mismo look & feel.
///
/// Lee los tokens del tema activo (`TmTheme.of(context)`), por lo que cada
/// app puede personalizar colores y tipografía.
class TmInputDecoration {
  TmInputDecoration._();

  // ========== DIMENSIONES ==========

  /// Espacio vertical entre el label y el campo.
  static const double labelGap = 6.0;

  /// Radio de los bordes
  static const double _borderRadius = 5.0;

  /// Ancho del borde
  static const double _borderWidth = 1.5;

  /// Ancho del borde cuando tiene foco
  static const double _focusedBorderWidth = 2.0;

  // ========== PADDING ==========

  /// Padding interno del contenido de los campos.
  static const EdgeInsets contentPadding = EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0);

  // ========== DECORACIÓN BASE ==========

  /// Genera una [InputDecoration] consistente para todos los inputs.
  ///
  /// Parámetros:
  /// - [hintText]: Texto del placeholder
  /// - [helperText]: Texto de ayuda que aparece debajo del input
  /// - [errorText]: Texto de error que aparece debajo del input
  /// - [prefixIcon]: Ícono que aparece al inicio del input
  /// - [suffixIcon]: Ícono que aparece al final del input
  /// - [enabled]: Si el input está habilitado o no
  static InputDecoration build(
    BuildContext context, {
    String? hintText,
    String? helperText,
    String? errorText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool enabled = true,
  }) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return InputDecoration(
      // Textos
      hintText: hintText,
      helperText: helperText,
      errorText: errorText,

      // Íconos
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,

      // Estilos de texto
      hintStyle: hintStyle(context),
      errorStyle: errorStyle(context),
      helperStyle: helperStyle(context),

      // Relleno
      filled: true,
      fillColor: enabled ? colors.background : colors.surfaceDisabled,
      contentPadding: contentPadding,

      // Bordes
      border: _buildBorder(colors.border),
      enabledBorder: _buildBorder(colors.border),
      focusedBorder: _buildFocusedBorder(colors.borderFocused),
      errorBorder: _buildBorder(colors.borderError),
      focusedErrorBorder: _buildFocusedBorder(colors.borderError),
      disabledBorder: _buildBorder(colors.border),

      // Comportamiento
      isDense: false,
    );
  }

  /// Construye un borde estándar
  static OutlineInputBorder _buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_borderRadius),
      borderSide: BorderSide(color: color, width: _borderWidth),
    );
  }

  /// Construye un borde para el estado focused
  static OutlineInputBorder _buildFocusedBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_borderRadius),
      borderSide: BorderSide(color: color, width: _focusedBorderWidth),
    );
  }

  /// Devuelve el [TextStyle] para el texto ingresado
  static TextStyle textStyle(BuildContext context) {
    final tm = TmTheme.of(context);
    return tm.textTheme.bodyRegular.copyWith(color: tm.colors.textPrimary);
  }

  /// Devuelve el [TextStyle] para el label
  static TextStyle labelStyle(BuildContext context) {
    final tm = TmTheme.of(context);
    return tm.textTheme.bodySMMedium.copyWith(color: tm.colors.textSecondary, height: 1.43);
  }

  /// Devuelve el [TextStyle] para el hint/placeholder
  static TextStyle hintStyle(BuildContext context) {
    final tm = TmTheme.of(context);
    return tm.textTheme.bodyRegular.copyWith(color: tm.colors.textDisabled, fontStyle: FontStyle.italic);
  }

  /// Devuelve el [TextStyle] para el texto de ayuda
  static TextStyle helperStyle(BuildContext context) {
    final tm = TmTheme.of(context);
    return tm.textTheme.labelRegular.copyWith(color: tm.colors.textSecondary, height: 1.33);
  }

  /// Devuelve el [TextStyle] para el texto de error
  static TextStyle errorStyle(BuildContext context) {
    final tm = TmTheme.of(context);
    return tm.textTheme.labelRegular.copyWith(color: tm.colors.error, height: 1.33);
  }

  /// Devuelve el [TextStyle] para el texto deshabilitado
  static TextStyle disabledTextStyle(BuildContext context) {
    final tm = TmTheme.of(context);
    return tm.textTheme.bodyRegular.copyWith(color: tm.colors.textDisabled);
  }
}
