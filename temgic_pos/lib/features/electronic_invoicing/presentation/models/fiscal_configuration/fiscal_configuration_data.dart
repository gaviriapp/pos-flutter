import 'package:temgic_pos/features/electronic_invoicing/presentation/models/summary/electronic_invoicing_summary_data.dart';

/// Estado de un rango de numeración.
enum FiscalRangeStatus {
  /// Rango vigente.
  active(label: 'Vigente'),

  /// Rango vencido.
  expired(label: 'Vencido');

  new({required this.label});

  /// Texto visible del estado.
  final String label;
}

/// Rango de numeración de facturación electrónica.
class FiscalRangeData {
  /// Crea el rango.
  const new({
    required this.id,
    required this.prefix,
    required this.documentType,
    required this.resolution,
    required this.validUntil,
    required this.remainingConsecutives,
    required this.status,
  });

  /// Identificador del rango.
  final String id;

  /// Prefijo de numeración.
  final String prefix;

  /// Tipo de documento.
  final String documentType;

  /// Número de resolución.
  final String resolution;

  /// Vigencia del rango.
  final DateTime validUntil;

  /// Consecutivos restantes.
  final int remainingConsecutives;

  /// Estado del rango.
  final FiscalRangeStatus status;

  /// Texto visible en el selector.
  String get dropdownLabel => '$prefix · $documentType';
}

/// Configuración fiscal de facturación electrónica.
class FiscalConfigurationData {
  /// Crea la configuración.
  const new({
    required this.businessName,
    required this.nit,
    required this.connectionStatus,
    required this.environment,
    required this.lastVerifiedAt,
    required this.ranges,
    required this.sendInvoiceByEmail,
    required this.taxProfileConfigured,
  });

  /// Razón social del negocio.
  final String businessName;

  /// NIT del negocio.
  final String nit;

  /// Estado de la conexión con Factus.
  final ElectronicInvoicingConnectionStatus connectionStatus;

  /// Ambiente de emisión.
  final ElectronicInvoicingEnvironment environment;

  /// Fecha y hora de la última verificación de conexión.
  final DateTime lastVerifiedAt;

  /// Rangos de numeración disponibles.
  final List<FiscalRangeData> ranges;

  /// Si envía la factura por correo automáticamente.
  final bool sendInvoiceByEmail;

  /// Si el perfil fiscal del negocio está configurado.
  final bool taxProfileConfigured;
}
