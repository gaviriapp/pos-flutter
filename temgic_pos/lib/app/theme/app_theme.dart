import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tema de marca de Temgic POS.
///
/// El color primario de la marca es `#81132A`. Sobrescribe los roles
/// primarios del [TmColorScheme] para que todo el design system lo use.
abstract final class AppTheme {
  /// Color primario de la marca.
  static const Color primary = Color(0xFF81132A);

  /// Color de las cards de contenido (solo tema claro).
  static const Color contentSurface = Color(0xFFF5F4EF);

  /// Fondo de la barra del selector segmentado (tipo de entrega).
  static const Color segmentedBackground = Color(0xFFEBEBEB);

  /// Fondo de la card de producto activa en Vender.
  static const Color menuCardActive = Color(0xFFF9ECEB);

  /// Fondo de la card de producto inactiva en Vender.
  static const Color menuCardBackground = Color(0xFFFFFFFF);

  /// Fondo de la categoría activa en Vender.
  static const Color categoryCardActive = Color(0xFFF5E8E8);

  /// Fondo de la categoría inactiva en Vender.
  static const Color categoryCardInactive = Color(0xFFF4ECE6);

  /// Fondo de la pantalla de turno activo.
  static const Color activeShiftBackground = Color(0xFFFBF9F5);

  /// Fondo claro de páginas de gestión.
  static const Color pageBackground = Color(0xFFFBF9F5);

  /// Fuente de la aplicación.
  static const String fontFamily = 'Poppins';

  /// Tema claro.
  static ThemeData get light =>
      TmTheme.light(colors: _scheme(TmColorScheme.light(), isDark: false), fontFamily: fontFamily);

  /// Tema oscuro.
  static ThemeData get dark =>
      TmTheme.dark(colors: _scheme(TmColorScheme.dark(), isDark: true), fontFamily: fontFamily);

  static TmColorScheme _scheme(TmColorScheme base, {required bool isDark}) {
    return base.copyWith(
      primary: primary,
      primaryHover: _shade(primary, 0.08),
      primaryPressed: _shade(primary, 0.18),
      primaryDisabled: _tint(primary, 0.55),
      primarySubtle: _tint(primary, 0.9),
      onPrimary: Colors.white,
      borderFocused: primary,
      surface: isDark ? null : contentSurface,
    );
  }

  static Color _shade(Color color, double amount) => Color.lerp(color, Colors.black, amount)!;

  static Color _tint(Color color, double amount) => Color.lerp(color, Colors.white, amount)!;
}
