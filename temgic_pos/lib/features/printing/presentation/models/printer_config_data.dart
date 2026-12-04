/// Impresora configurada para el POS.
class PrinterConfigData {
  /// Crea la impresora.
  const new({required this.id, required this.name, required this.deviceId, required this.paperWidthMm});

  /// Identificador de la impresora.
  final String id;

  /// Nombre visible.
  final String name;

  /// Identificador del dispositivo de impresión.
  final String deviceId;

  /// Ancho de papel en milímetros.
  final int paperWidthMm;

  /// Crea una copia con los datos indicados.
  PrinterConfigData copyWith({String? name, String? deviceId, int? paperWidthMm}) {
    return PrinterConfigData(
      id: id,
      name: name ?? this.name,
      deviceId: deviceId ?? this.deviceId,
      paperWidthMm: paperWidthMm ?? this.paperWidthMm,
    );
  }
}
