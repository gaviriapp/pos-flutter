import 'package:temgic_pos/features/electronic_invoicing/presentation/models/documents/invoicing_document_data.dart';

/// Fecha usada como "hoy" en los mocks de facturación electrónica.
final DateTime mockInvoicingToday = DateTime(2026, 11, 15);

/// Documentos mock de facturación electrónica.
final List<InvoicingDocumentData> mockInvoicingDocuments = [
  InvoicingDocumentData(
    id: 'doc-1044',
    issuedAt: DateTime(2026, 11, 15, 10, 38),
    saleNumber: '1044',
    customerName: 'María Pérez',
    total: 68000,
    status: InvoicingDocumentStatus.error,
  ),
  InvoicingDocumentData(
    id: 'doc-1043',
    issuedAt: DateTime(2026, 11, 15, 9, 12),
    saleNumber: '1043',
    customerName: 'Carlos Ruiz',
    total: 42500,
    status: InvoicingDocumentStatus.issued,
    invoiceNumber: 'FE-1043',
  ),
  InvoicingDocumentData(
    id: 'doc-1042',
    issuedAt: DateTime(2026, 11, 15, 8, 45),
    saleNumber: '1042',
    customerName: 'Ana Gómez',
    total: 31000,
    status: InvoicingDocumentStatus.issued,
    invoiceNumber: 'FE-1042',
  ),
  InvoicingDocumentData(
    id: 'doc-1041',
    issuedAt: DateTime(2026, 11, 14, 18, 20),
    saleNumber: '1041',
    customerName: 'Juan Díaz',
    total: 55000,
    status: InvoicingDocumentStatus.pending,
  ),
];
