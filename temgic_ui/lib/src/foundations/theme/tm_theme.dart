import 'package:flutter/material.dart';

import '../colors/tm_color_scheme.dart';
import '../tm_radius.dart';
import '../tm_shadows.dart';
import '../tm_spacing.dart';
import '../typography/tm_text_theme.dart';
import 'tm_theme_data.dart';

/// Punto de entrada del theming de TEMGIC UI.
///
/// ## Uso en la app
/// ```dart
/// MaterialApp(
///   theme: TmTheme.light(fontFamily: 'Lexend'),
///   darkTheme: TmTheme.dark(fontFamily: 'Lexend'),
///   themeMode: ThemeMode.system,
/// )
/// ```
///
/// La app define su fuente en su `pubspec.yaml` (sección `fonts:`) y pasa la
/// familia con [fontFamily]. Los colores son opcionales: si no se pasan, se
/// usa el preset del design system; si se pasan, la app controla cada rol.
///
/// ## Uso en componentes
/// ```dart
/// final tm = TmTheme.of(context);
/// tm.colors.success;
/// tm.textTheme.bodyMedium;
/// tm.shadows.sm;
/// ```
abstract final class TmTheme {
  /// Tokens del tema activo. Si la app no configuró el tema, devuelve el
  /// preset por defecto ([TmThemeData.fallback]).
  static TmThemeData of(BuildContext context) => Theme.of(context).extension<TmThemeData>() ?? TmThemeData.fallback;

  /// Construye el [ThemeData] para el tema claro.
  static ThemeData light({TmColorScheme? colors, String? fontFamily, TmTextTheme? textTheme, TmShadows? shadows}) {
    return _build(
      brightness: Brightness.light,
      colors: colors ?? TmColorScheme.light(),
      fontFamily: fontFamily,
      textTheme: textTheme,
      shadows: shadows ?? TmShadows.light(),
    );
  }

  /// Construye el [ThemeData] para el tema oscuro.
  static ThemeData dark({TmColorScheme? colors, String? fontFamily, TmTextTheme? textTheme, TmShadows? shadows}) {
    return _build(
      brightness: Brightness.dark,
      colors: colors ?? TmColorScheme.dark(),
      fontFamily: fontFamily,
      textTheme: textTheme,
      shadows: shadows ?? TmShadows.dark(),
    );
  }

  static ThemeData _build({
    required Brightness brightness,
    required TmColorScheme colors,
    required String? fontFamily,
    required TmTextTheme? textTheme,
    required TmShadows shadows,
  }) {
    final data = TmThemeData(
      colors: colors,
      textTheme: textTheme ?? TmTextTheme.defaults(fontFamily: fontFamily),
      shadows: shadows,
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      error: colors.error,
      onError: colors.onError,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      surfaceContainerHighest: colors.surfaceVariant,
      onSurfaceVariant: colors.textSecondary,
      outline: colors.border,
      outlineVariant: colors.borderSubtle,
    );

    return ThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      fontFamily: fontFamily,
      textTheme: _materialTextTheme(data.textTheme, colors),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: colors.textPrimary, borderRadius: BorderRadius.circular(TmRadius.sm)),
        textStyle: data.textTheme.label.copyWith(color: colors.background),
        padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs, vertical: TmSpacing.xxs),
        waitDuration: const Duration(milliseconds: 300),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TmRadius.lg)),
        titleTextStyle: data.textTheme.subheadingSM.copyWith(color: colors.textPrimary),
        contentTextStyle: data.textTheme.bodySM.copyWith(color: colors.textSecondary),
        elevation: 0,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        modalBackgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(TmRadius.lg))),
        showDragHandle: true,
        dragHandleColor: colors.border,
        elevation: 0,
        modalElevation: 0,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TmRadius.md)),
        textStyle: data.textTheme.bodySM.copyWith(color: colors.textPrimary),
        elevation: 0,
      ),
      extensions: [data],
    );
  }

  static TextTheme _materialTextTheme(TmTextTheme t, TmColorScheme c) {
    return TextTheme(
      displayLarge: t.display,
      displayMedium: t.headingXL,
      displaySmall: t.headingLG,
      headlineMedium: t.subheadingLG,
      headlineSmall: t.subheadingSM,
      titleLarge: t.subheadingLG,
      titleMedium: t.bodySemiBold,
      titleSmall: t.bodySMMedium,
      bodyLarge: t.bodyRegular,
      bodyMedium: t.bodyMedium,
      bodySmall: t.bodySM,
      labelLarge: t.bodySMMedium,
      labelMedium: t.label,
      labelSmall: t.labelRegular,
    ).apply(bodyColor: c.textPrimary, displayColor: c.textPrimary);
  }
}
