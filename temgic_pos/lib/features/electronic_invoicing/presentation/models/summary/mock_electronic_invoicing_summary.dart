import 'package:temgic_pos/features/electronic_invoicing/presentation/models/summary/electronic_invoicing_summary_data.dart';

/// Resumen mock de facturación electrónica.
final ElectronicInvoicingSummaryData mockElectronicInvoicingSummary = ElectronicInvoicingSummaryData(
  businessName: 'La Esquina S.A.S.',
  connectionStatus: ElectronicInvoicingConnectionStatus.connected,
  environment: ElectronicInvoicingEnvironment.production,
  lastVerifiedAt: DateTime(2026, 11, 26, 10, 42),
  validatedToday: 42,
  pendingToday: 2,
  errorToday: 1,
  prefix: 'FV',
  rangeValidUntil: DateTime(2027, 6, 30),
  remainingConsecutives: 452,
  planName: 'Plan Factus',
  planValidUntil: DateTime(2027, 6, 30),
  availableDocuments: 1248,
);
