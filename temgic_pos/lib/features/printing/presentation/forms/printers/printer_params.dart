/// Parámetros para crear una impresora.
class PrinterParams {
  /// Crea los params.
  const new({required this.deviceId, required this.name, required this.paperWidthMm});

  /// Identificador del dispositivo de impresión.
  final String deviceId;

  /// Nombre visible en el POS.
  final String name;

  /// Ancho de papel en milímetros.
  final int paperWidthMm;
}
