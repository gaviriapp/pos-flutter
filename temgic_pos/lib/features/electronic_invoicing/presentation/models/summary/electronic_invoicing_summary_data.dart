/// Estado de la conexión con el proveedor de facturación electrónica.
enum ElectronicInvoicingConnectionStatus {
  /// La cuenta está conectada y emitiendo.
  connected,

  /// La cuenta no está conectada.
  disconnected,
}

/// Ambiente de emisión de facturación electrónica.
enum ElectronicInvoicingEnvironment {
  /// Ambiente de producción.
  production,

  /// Ambiente de pruebas.
  testing,
}

/// Datos de presentación del resumen de facturación electrónica.
class ElectronicInvoicingSummaryData {
  /// Crea el resumen.
  const new({
    required this.businessName,
    required this.connectionStatus,
    required this.environment,
    required this.lastVerifiedAt,
    required this.validatedToday,
    required this.pendingToday,
    required this.errorToday,
    required this.prefix,
    required this.rangeValidUntil,
    required this.remainingConsecutives,
    required this.planName,
    required this.planValidUntil,
    required this.availableDocuments,
  });

  /// Nombre del negocio asociado a la cuenta.
  final String businessName;

  /// Estado de la conexión con Factus.
  final ElectronicInvoicingConnectionStatus connectionStatus;

  /// Ambiente en el que se emiten los documentos.
  final ElectronicInvoicingEnvironment environment;

  /// Fecha y hora de la última verificación de estado.
  final DateTime lastVerifiedAt;

  /// Facturas validadas durante el día.
  final int validatedToday;

  /// Facturas pendientes durante el día.
  final int pendingToday;

  /// Facturas con error durante el día.
  final int errorToday;

  /// Prefijo del rango de facturación.
  final String prefix;

  /// Fecha de vigencia del rango de facturación.
  final DateTime rangeValidUntil;

  /// Consecutivos restantes del rango.
  final int remainingConsecutives;

  /// Nombre del plan contratado.
  final String planName;

  /// Fecha de vigencia del plan.
  final DateTime planValidUntil;

  /// Documentos disponibles en el plan.
  final int availableDocuments;
}
