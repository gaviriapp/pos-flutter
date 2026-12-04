import 'package:temgic_pos/features/electronic_invoicing/presentation/models/fiscal_configuration/fiscal_configuration_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/summary/electronic_invoicing_summary_data.dart';

/// Configuración fiscal mock del negocio.
final FiscalConfigurationData mockFiscalConfiguration = FiscalConfigurationData(
  businessName: 'La Esquina S.A.S.',
  nit: '900.123.456-8',
  connectionStatus: ElectronicInvoicingConnectionStatus.connected,
  environment: ElectronicInvoicingEnvironment.production,
  lastVerifiedAt: DateTime(2026, 11, 26, 10, 42),
  ranges: [
    FiscalRangeData(
      id: 'fv',
      prefix: 'FV',
      documentType: 'Factura electrónica de venta',
      resolution: '18764000123456',
      validUntil: DateTime(2027, 6, 30),
      remainingConsecutives: 452,
      status: FiscalRangeStatus.active,
    ),
    FiscalRangeData(
      id: 'nc',
      prefix: 'NC',
      documentType: 'Nota crédito electrónica',
      resolution: '18764000654321',
      validUntil: DateTime(2027, 6, 30),
      remainingConsecutives: 128,
      status: FiscalRangeStatus.active,
    ),
  ],
  sendInvoiceByEmail: true,
  taxProfileConfigured: true,
);
