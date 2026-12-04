/// Punto de datos para una gráfica de barras de reportes.
class ReportBarPoint {
  /// Crea el punto.
  const new({required this.label, required this.value, this.tooltip});

  /// Etiqueta del eje X.
  final String label;

  /// Valor de la barra.
  final double value;

  /// Texto opcional para el tooltip.
  final String? tooltip;
}
