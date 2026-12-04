import 'package:flutter/material.dart';

import '../colors/tm_color_scheme.dart';
import '../tm_shadows.dart';
import '../typography/tm_text_theme.dart';

/// Tokens de tema de TEMGIC UI.
///
/// Es el [ThemeExtension] que viaja dentro de `ThemeData` y que los
/// componentes leen con `TmTheme.of(context)`.
///
/// Agrupa:
/// - [colors]: esquema semántico configurable por app
/// - [textTheme]: escala tipográfica configurable (familia de la app)
/// - [shadows]: sombras del tema (light/dark)
@immutable
class TmThemeData extends ThemeExtension<TmThemeData> {
  const TmThemeData({required this.colors, required this.textTheme, required this.shadows});

  /// Colores semánticos del design system
  final TmColorScheme colors;

  /// Escala tipográfica del design system
  final TmTextTheme textTheme;

  /// Sombras del tema
  final TmShadows shadows;

  /// Tema por defecto (light Temgic) usado cuando la app no configura nada.
  static final TmThemeData fallback = TmThemeData(
    colors: TmColorScheme.light(),
    textTheme: TmTextTheme.defaults(),
    shadows: TmShadows.light(),
  );

  @override
  TmThemeData copyWith({TmColorScheme? colors, TmTextTheme? textTheme, TmShadows? shadows}) {
    return TmThemeData(
      colors: colors ?? this.colors,
      textTheme: textTheme ?? this.textTheme,
      shadows: shadows ?? this.shadows,
    );
  }

  @override
  TmThemeData lerp(ThemeExtension<TmThemeData>? other, double t) {
    if (other is! TmThemeData) {
      return this;
    }
    return TmThemeData(
      colors: TmColorScheme.lerp(colors, other.colors, t),
      textTheme: TmTextTheme.lerp(textTheme, other.textTheme, t),
      shadows: TmShadows.lerp(shadows, other.shadows, t),
    );
  }
}
