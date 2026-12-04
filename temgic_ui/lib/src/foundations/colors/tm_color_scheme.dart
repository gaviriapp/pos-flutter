import 'package:flutter/material.dart';

import 'tm_colors.dart';

/// Esquema de colores semánticos de TEMGIC UI.
///
/// La app define su propio esquema (todos los roles son `required`) y lo
/// inyecta con `TmTheme.light(colors: ...)` / `TmTheme.dark(colors: ...)`.
///
/// El design system expone los presets [TmColorScheme.light] y
/// [TmColorScheme.dark] (basados en [TmColors]) como punto de partida o
/// fallback. Las apps que quieren control total pasan su propio esquema.
@immutable
class TmColorScheme {
  const TmColorScheme({
    required this.primary,
    required this.primaryHover,
    required this.primaryPressed,
    required this.primaryDisabled,
    required this.primarySubtle,
    required this.onPrimary,
    required this.secondary,
    required this.secondaryHover,
    required this.secondaryPressed,
    required this.secondarySubtle,
    required this.onSecondary,
    required this.error,
    required this.errorHover,
    required this.errorPressed,
    required this.errorSubtle,
    required this.onError,
    required this.success,
    required this.successHover,
    required this.successSubtle,
    required this.onSuccess,
    required this.warning,
    required this.warningHover,
    required this.warningSubtle,
    required this.onWarning,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.surfaceDisabled,
    required this.overlay,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textOnDark,
    required this.border,
    required this.borderFocused,
    required this.borderError,
    required this.borderSubtle,
    required this.divider,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.iconTertiary,
    required this.iconDisabled,
    required this.iconOnDark,
  });

  // ========== PRIMARY / BRAND ==========

  /// Color para acciones primarias principales (botones, CTAs)
  final Color primary;

  /// Color para hover en acciones primarias
  final Color primaryHover;

  /// Color para pressed en acciones primarias
  final Color primaryPressed;

  /// Color para elementos deshabilitados primarios
  final Color primaryDisabled;

  /// Fondo sutil con tinte primario (alertas suaves, highlights)
  final Color primarySubtle;

  /// Color para texto/iconos sobre fondo primario
  final Color onPrimary;

  // ========== SECONDARY ==========

  /// Color para acciones secundarias (botones secundarios, links)
  final Color secondary;

  /// Color para hover en acciones secundarias
  final Color secondaryHover;

  /// Color para pressed en acciones secundarias
  final Color secondaryPressed;

  /// Fondo sutil con tinte secundario
  final Color secondarySubtle;

  /// Color para texto/iconos sobre fondo secundario
  final Color onSecondary;

  // ========== ERROR ==========

  /// Color para estados de error y alertas críticas
  final Color error;

  /// Color para hover en elementos de error
  final Color errorHover;

  /// Color para pressed en elementos de error
  final Color errorPressed;

  /// Fondo sutil para mensajes de error
  final Color errorSubtle;

  /// Color para texto/iconos sobre fondo de error
  final Color onError;

  // ========== SUCCESS ==========

  /// Color para estados de éxito y confirmaciones
  final Color success;

  /// Color para hover en elementos de éxito
  final Color successHover;

  /// Fondo sutil para mensajes de éxito
  final Color successSubtle;

  /// Color para texto/iconos sobre fondo de éxito
  final Color onSuccess;

  // ========== WARNING ==========

  /// Color para advertencias y precauciones
  final Color warning;

  /// Color para hover en elementos de advertencia
  final Color warningHover;

  /// Fondo sutil para mensajes de advertencia
  final Color warningSubtle;

  /// Color para texto/iconos sobre fondo de advertencia
  final Color onWarning;

  // ========== SURFACES ==========

  /// Fondo principal de la aplicación
  final Color background;

  /// Fondo para superficies elevadas (cards, modals)
  final Color surface;

  /// Fondo alternativo para secciones
  final Color surfaceVariant;

  /// Fondo para elementos deshabilitados
  final Color surfaceDisabled;

  /// Overlay oscuro para modals y dialogs
  final Color overlay;

  // ========== TEXT ==========

  /// Texto principal con máximo contraste
  final Color textPrimary;

  /// Texto secundario con contraste reducido (labels, descripciones)
  final Color textSecondary;

  /// Texto terciario de menor jerarquía (hints, timestamps)
  final Color textTertiary;

  /// Texto deshabilitado
  final Color textDisabled;

  /// Texto sobre fondos oscuros
  final Color textOnDark;

  // ========== BORDERS & DIVIDERS ==========

  /// Borde por defecto (inputs, cards)
  final Color border;

  /// Borde cuando el elemento tiene foco
  final Color borderFocused;

  /// Borde en estado de error
  final Color borderError;

  /// Borde más sutil (divisores, separadores)
  final Color borderSubtle;

  /// Divisor de secciones
  final Color divider;

  // ========== ICONS ==========

  /// Íconos primarios (alta importancia)
  final Color iconPrimary;

  /// Íconos secundarios (importancia media)
  final Color iconSecondary;

  /// Íconos terciarios (baja importancia)
  final Color iconTertiary;

  /// Íconos deshabilitados
  final Color iconDisabled;

  /// Íconos sobre fondos oscuros
  final Color iconOnDark;

  /// Preset claro por defecto del design system.
  factory TmColorScheme.light() => const TmColorScheme(
    primary: TmColors.primary500,
    primaryHover: TmColors.primary600,
    primaryPressed: TmColors.primary700,
    primaryDisabled: TmColors.primary300,
    primarySubtle: TmColors.primary100,
    onPrimary: TmColors.white,
    secondary: TmColors.secondary500,
    secondaryHover: TmColors.secondary600,
    secondaryPressed: TmColors.secondary700,
    secondarySubtle: TmColors.secondary100,
    onSecondary: TmColors.white,
    error: TmColors.error500,
    errorHover: TmColors.error600,
    errorPressed: TmColors.error700,
    errorSubtle: TmColors.error100,
    onError: TmColors.white,
    success: TmColors.success500,
    successHover: TmColors.success600,
    successSubtle: TmColors.success100,
    onSuccess: TmColors.white,
    warning: TmColors.warning500,
    warningHover: TmColors.warning600,
    warningSubtle: TmColors.warning100,
    onWarning: TmColors.grey900,
    background: TmColors.white,
    surface: TmColors.white,
    surfaceVariant: TmColors.grey100,
    surfaceDisabled: TmColors.grey200,
    overlay: Color(0x80000000),
    textPrimary: TmColors.blackText,
    textSecondary: TmColors.grey800,
    textTertiary: TmColors.grey600,
    textDisabled: TmColors.grey400,
    textOnDark: TmColors.white,
    border: TmColors.grey300,
    borderFocused: TmColors.primary500,
    borderError: TmColors.error500,
    borderSubtle: TmColors.grey200,
    divider: TmColors.grey300,
    iconPrimary: TmColors.grey900,
    iconSecondary: TmColors.grey600,
    iconTertiary: TmColors.grey500,
    iconDisabled: TmColors.grey400,
    iconOnDark: TmColors.white,
  );

  /// Preset oscuro provisional del design system.
  ///
  /// Valores derivados de las escalas de [TmColors]; ajustables sin romper
  /// la API (las apps pueden sobreescribir cualquier rol).
  factory TmColorScheme.dark() => const TmColorScheme(
    primary: TmColors.primary400,
    primaryHover: TmColors.primary300,
    primaryPressed: TmColors.primary200,
    primaryDisabled: TmColors.primary800,
    primarySubtle: TmColors.primary900,
    onPrimary: TmColors.grey900,
    secondary: TmColors.secondary400,
    secondaryHover: TmColors.secondary300,
    secondaryPressed: TmColors.secondary200,
    secondarySubtle: TmColors.secondary900,
    onSecondary: TmColors.grey900,
    error: TmColors.error400,
    errorHover: TmColors.error300,
    errorPressed: TmColors.error200,
    errorSubtle: TmColors.error900,
    onError: TmColors.grey900,
    success: TmColors.success400,
    successHover: TmColors.success300,
    successSubtle: TmColors.success900,
    onSuccess: TmColors.grey900,
    warning: TmColors.warning400,
    warningHover: TmColors.warning300,
    warningSubtle: TmColors.warning900,
    onWarning: TmColors.grey900,
    background: TmColors.grey900,
    surface: TmColors.grey800,
    surfaceVariant: TmColors.grey700,
    surfaceDisabled: TmColors.grey700,
    overlay: Color(0x99000000),
    textPrimary: TmColors.white,
    textSecondary: TmColors.grey300,
    textTertiary: TmColors.grey500,
    textDisabled: TmColors.grey600,
    textOnDark: TmColors.white,
    border: TmColors.grey700,
    borderFocused: TmColors.primary400,
    borderError: TmColors.error400,
    borderSubtle: TmColors.grey800,
    divider: TmColors.grey700,
    iconPrimary: TmColors.white,
    iconSecondary: TmColors.grey400,
    iconTertiary: TmColors.grey500,
    iconDisabled: TmColors.grey600,
    iconOnDark: TmColors.white,
  );

  /// Crea una copia con los roles indicados reemplazados.
  TmColorScheme copyWith({
    Color? primary,
    Color? primaryHover,
    Color? primaryPressed,
    Color? primaryDisabled,
    Color? primarySubtle,
    Color? onPrimary,
    Color? secondary,
    Color? secondaryHover,
    Color? secondaryPressed,
    Color? secondarySubtle,
    Color? onSecondary,
    Color? error,
    Color? errorHover,
    Color? errorPressed,
    Color? errorSubtle,
    Color? onError,
    Color? success,
    Color? successHover,
    Color? successSubtle,
    Color? onSuccess,
    Color? warning,
    Color? warningHover,
    Color? warningSubtle,
    Color? onWarning,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? surfaceDisabled,
    Color? overlay,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? textOnDark,
    Color? border,
    Color? borderFocused,
    Color? borderError,
    Color? borderSubtle,
    Color? divider,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? iconTertiary,
    Color? iconDisabled,
    Color? iconOnDark,
  }) {
    return TmColorScheme(
      primary: primary ?? this.primary,
      primaryHover: primaryHover ?? this.primaryHover,
      primaryPressed: primaryPressed ?? this.primaryPressed,
      primaryDisabled: primaryDisabled ?? this.primaryDisabled,
      primarySubtle: primarySubtle ?? this.primarySubtle,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      secondaryHover: secondaryHover ?? this.secondaryHover,
      secondaryPressed: secondaryPressed ?? this.secondaryPressed,
      secondarySubtle: secondarySubtle ?? this.secondarySubtle,
      onSecondary: onSecondary ?? this.onSecondary,
      error: error ?? this.error,
      errorHover: errorHover ?? this.errorHover,
      errorPressed: errorPressed ?? this.errorPressed,
      errorSubtle: errorSubtle ?? this.errorSubtle,
      onError: onError ?? this.onError,
      success: success ?? this.success,
      successHover: successHover ?? this.successHover,
      successSubtle: successSubtle ?? this.successSubtle,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      warningHover: warningHover ?? this.warningHover,
      warningSubtle: warningSubtle ?? this.warningSubtle,
      onWarning: onWarning ?? this.onWarning,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      surfaceDisabled: surfaceDisabled ?? this.surfaceDisabled,
      overlay: overlay ?? this.overlay,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      textOnDark: textOnDark ?? this.textOnDark,
      border: border ?? this.border,
      borderFocused: borderFocused ?? this.borderFocused,
      borderError: borderError ?? this.borderError,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      divider: divider ?? this.divider,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      iconTertiary: iconTertiary ?? this.iconTertiary,
      iconDisabled: iconDisabled ?? this.iconDisabled,
      iconOnDark: iconOnDark ?? this.iconOnDark,
    );
  }

  /// Interpola dos esquemas (usado por `ThemeData.lerp` al cambiar de tema).
  static TmColorScheme lerp(TmColorScheme a, TmColorScheme b, double t) {
    if (identical(a, b)) {
      return a;
    }
    return TmColorScheme(
      primary: Color.lerp(a.primary, b.primary, t)!,
      primaryHover: Color.lerp(a.primaryHover, b.primaryHover, t)!,
      primaryPressed: Color.lerp(a.primaryPressed, b.primaryPressed, t)!,
      primaryDisabled: Color.lerp(a.primaryDisabled, b.primaryDisabled, t)!,
      primarySubtle: Color.lerp(a.primarySubtle, b.primarySubtle, t)!,
      onPrimary: Color.lerp(a.onPrimary, b.onPrimary, t)!,
      secondary: Color.lerp(a.secondary, b.secondary, t)!,
      secondaryHover: Color.lerp(a.secondaryHover, b.secondaryHover, t)!,
      secondaryPressed: Color.lerp(a.secondaryPressed, b.secondaryPressed, t)!,
      secondarySubtle: Color.lerp(a.secondarySubtle, b.secondarySubtle, t)!,
      onSecondary: Color.lerp(a.onSecondary, b.onSecondary, t)!,
      error: Color.lerp(a.error, b.error, t)!,
      errorHover: Color.lerp(a.errorHover, b.errorHover, t)!,
      errorPressed: Color.lerp(a.errorPressed, b.errorPressed, t)!,
      errorSubtle: Color.lerp(a.errorSubtle, b.errorSubtle, t)!,
      onError: Color.lerp(a.onError, b.onError, t)!,
      success: Color.lerp(a.success, b.success, t)!,
      successHover: Color.lerp(a.successHover, b.successHover, t)!,
      successSubtle: Color.lerp(a.successSubtle, b.successSubtle, t)!,
      onSuccess: Color.lerp(a.onSuccess, b.onSuccess, t)!,
      warning: Color.lerp(a.warning, b.warning, t)!,
      warningHover: Color.lerp(a.warningHover, b.warningHover, t)!,
      warningSubtle: Color.lerp(a.warningSubtle, b.warningSubtle, t)!,
      onWarning: Color.lerp(a.onWarning, b.onWarning, t)!,
      background: Color.lerp(a.background, b.background, t)!,
      surface: Color.lerp(a.surface, b.surface, t)!,
      surfaceVariant: Color.lerp(a.surfaceVariant, b.surfaceVariant, t)!,
      surfaceDisabled: Color.lerp(a.surfaceDisabled, b.surfaceDisabled, t)!,
      overlay: Color.lerp(a.overlay, b.overlay, t)!,
      textPrimary: Color.lerp(a.textPrimary, b.textPrimary, t)!,
      textSecondary: Color.lerp(a.textSecondary, b.textSecondary, t)!,
      textTertiary: Color.lerp(a.textTertiary, b.textTertiary, t)!,
      textDisabled: Color.lerp(a.textDisabled, b.textDisabled, t)!,
      textOnDark: Color.lerp(a.textOnDark, b.textOnDark, t)!,
      border: Color.lerp(a.border, b.border, t)!,
      borderFocused: Color.lerp(a.borderFocused, b.borderFocused, t)!,
      borderError: Color.lerp(a.borderError, b.borderError, t)!,
      borderSubtle: Color.lerp(a.borderSubtle, b.borderSubtle, t)!,
      divider: Color.lerp(a.divider, b.divider, t)!,
      iconPrimary: Color.lerp(a.iconPrimary, b.iconPrimary, t)!,
      iconSecondary: Color.lerp(a.iconSecondary, b.iconSecondary, t)!,
      iconTertiary: Color.lerp(a.iconTertiary, b.iconTertiary, t)!,
      iconDisabled: Color.lerp(a.iconDisabled, b.iconDisabled, t)!,
      iconOnDark: Color.lerp(a.iconOnDark, b.iconOnDark, t)!,
    );
  }
}
