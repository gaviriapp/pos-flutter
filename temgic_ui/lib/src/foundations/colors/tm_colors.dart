import 'package:flutter/material.dart';

/// Colores base del design system TEMGIC UI con escalas de variantes.
///
/// Esta clase contiene los tokens de color fundamentales organizados en escalas
/// de 100-900, donde:
/// - 100-200: Tonos muy claros, ideales para fondos sutiles
/// - 300-400: Tonos claros, para bordes y estados deshabilitados
/// - 500-600: Tonos principales, para acciones y elementos destacados
/// - 700-800: Tonos oscuros, para hover y estados pressed
/// - 900: Tono más oscuro, para máximo contraste
///
/// **Importante:** No uses estos colores directamente en componentes.
/// Utiliza [TmColorScheme] (tema) para acceder a colores con significado
/// semántico.
abstract class TmColors {
  // ========== PRIMARY SCALE (Verde Temgic) ==========

  /// Primary 100 - Tono más claro
  static const Color primary100 = Color(0xFFE8F8F0);

  /// Primary 200
  static const Color primary200 = Color(0xFFC2EDD9);

  /// Primary 300
  static const Color primary300 = Color(0xFF8FDDB7);

  /// Primary 400
  static const Color primary400 = Color(0xFF5DD494);

  /// Primary 500 - Color principal de marca (#2ECC71)
  static const Color primary500 = Color(0xFF2ECC71);

  /// Primary 600 - On Primary (#27A360)
  static const Color primary600 = Color(0xFF27A360);

  /// Primary 700
  static const Color primary700 = Color(0xFF1F7A4D);

  /// Primary 800
  static const Color primary800 = Color(0xFF17523A);

  /// Primary 900 - Tono más oscuro
  static const Color primary900 = Color(0xFF0F2927);

  // ========== GREY SCALE (Neutros) ==========

  /// Grey 100 - Light Gray (#F2F2F2)
  static const Color grey100 = Color(0xFFF2F2F2);

  /// Grey 200
  static const Color grey200 = Color(0xFFE8E8E8);

  /// Grey 300
  static const Color grey300 = Color(0xFFDDDDDD);

  /// Grey 400
  static const Color grey400 = Color(0xFFD0D0D0);

  /// Grey 500 - Medium Gray (#D0D0D0)
  static const Color grey500 = Color(0xFFD0D0D0);

  /// Grey 600
  static const Color grey600 = Color(0xFF999999);

  /// Grey 700
  static const Color grey700 = Color(0xFF666666);

  /// Grey 800 - Dark Gray (#333333)
  static const Color grey800 = Color(0xFF333333);

  /// Grey 900 - Casi negro
  static const Color grey900 = Color(0xFF1A1A1A);

  // ========== ERROR SCALE (Rojo) ==========

  /// Error 100 - Tono más claro
  static const Color error100 = Color(0xFFFCE6E6);

  /// Error 200
  static const Color error200 = Color(0xFFF8CCCC);

  /// Error 300
  static const Color error300 = Color(0xFFF19999);

  /// Error 400
  static const Color error400 = Color(0xFFEB6666);

  /// Error 500 - Advertising Error Color (#E20000)
  static const Color error500 = Color(0xFFE20000);

  /// Error 600
  static const Color error600 = Color(0xFFB50000);

  /// Error 700
  static const Color error700 = Color(0xFF880000);

  /// Error 800
  static const Color error800 = Color(0xFF5C0000);

  /// Error 900 - Tono más oscuro
  static const Color error900 = Color(0xFF2F0000);

  // ========== SECONDARY SCALE (Azul) ==========

  /// Secondary 100 - Tono más claro
  static const Color secondary100 = Color(0xFFE8F4FC);

  /// Secondary 200
  static const Color secondary200 = Color(0xFFC4E2F8);

  /// Secondary 300
  static const Color secondary300 = Color(0xFF91CDF2);

  /// Secondary 400
  static const Color secondary400 = Color(0xFF62B2EA);

  /// Secondary 500 - Auxiliary Color (#3498DD)
  static const Color secondary500 = Color(0xFF3498DD);

  /// Secondary 600
  static const Color secondary600 = Color(0xFF2A7AB1);

  /// Secondary 700
  static const Color secondary700 = Color(0xFF205C85);

  /// Secondary 800
  static const Color secondary800 = Color(0xFF163D59);

  /// Secondary 900 - Tono más oscuro
  static const Color secondary900 = Color(0xFF0B1F2C);

  // ========== SUCCESS SCALE (Verde alternativo para estados) ==========

  /// Success 100 - Tono más claro
  static const Color success100 = Color(0xFFE8F5E9);

  /// Success 200
  static const Color success200 = Color(0xFFC8E6C9);

  /// Success 300
  static const Color success300 = Color(0xFFA5D6A7);

  /// Success 400
  static const Color success400 = Color(0xFF81C784);

  /// Success 500 - Color principal de éxito
  static const Color success500 = Color(0xFF66BB6A);

  /// Success 600
  static const Color success600 = Color(0xFF4CAF50);

  /// Success 700
  static const Color success700 = Color(0xFF43A047);

  /// Success 800
  static const Color success800 = Color(0xFF388E3C);

  /// Success 900 - Tono más oscuro
  static const Color success900 = Color(0xFF2E7D32);

  // ========== WARNING SCALE (Amarillo/Naranja) ==========

  /// Warning 100 - Tono más claro
  static const Color warning100 = Color(0xFFFFF8E1);

  /// Warning 200
  static const Color warning200 = Color(0xFFFFECB3);

  /// Warning 300
  static const Color warning300 = Color(0xFFFFE082);

  /// Warning 400
  static const Color warning400 = Color(0xFFFFD54F);

  /// Warning 500 - Color principal de advertencia
  static const Color warning500 = Color(0xFFFFCA28);

  /// Warning 600
  static const Color warning600 = Color(0xFFFFB300);

  /// Warning 700
  static const Color warning700 = Color(0xFFFFA000);

  /// Warning 800
  static const Color warning800 = Color(0xFFFF8F00);

  /// Warning 900 - Tono más oscuro
  static const Color warning900 = Color(0xFFFF6F00);

  // ========== BASE COLORS ==========

  /// Blanco puro
  static const Color white = Color(0xFFFFFFFF);

  /// Negro puro
  static const Color black = Color(0xFF000000);

  /// Negro casi puro para texto (#1B1B1B)
  static const Color blackText = Color(0xFF1B1B1B);
}
