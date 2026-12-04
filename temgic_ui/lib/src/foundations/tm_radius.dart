/// Sistema de border radius del design system TEMGIC UI.
///
/// Esta clase contiene los valores de radio de borde estandarizados
/// para mantener consistencia visual en toda la aplicación.
///
/// Los valores están organizados desde el más pequeño (zero) hasta
/// el más grande (full para círculos perfectos).
abstract class TmRadius {
  /// Sin borde redondeado (0px)
  /// Usar para elementos completamente cuadrados.
  static const double zero = 0.0;

  /// Extra small (4px)
  /// Para elementos pequeños con bordes sutilmente redondeados.
  static const double xs = 4.0;

  /// Small (8px)
  /// Radio estándar para inputs, chips y elementos pequeños.
  static const double sm = 8.0;

  /// Medium (12px)
  /// Radio para botones, cards y elementos medianos.
  static const double md = 12.0;

  /// Large (16px)
  /// Radio para cards grandes y contenedores principales.
  static const double lg = 16.0;

  /// Extra large (28px)
  /// Radio para elementos destacados con bordes muy redondeados.
  static const double xl = 28.0;

  /// Extra extra large (32px)
  /// Radio máximo antes del círculo completo.
  static const double xxl = 32.0;

  /// Full (999px)
  /// Para círculos perfectos o elementos completamente redondeados.
  /// El valor alto garantiza que sea circular independientemente del tamaño.
  static const double full = 999.0;
}
