/// Dispositivo de impresión detectado en el equipo.
class PrinterDeviceData {
  /// Crea el dispositivo.
  const new({required this.id, required this.name});

  /// Identificador del dispositivo.
  final String id;

  /// Nombre visible.
  final String name;
}
