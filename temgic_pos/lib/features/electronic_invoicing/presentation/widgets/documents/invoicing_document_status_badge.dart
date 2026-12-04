import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/documents/invoicing_document_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Badge con el estado de un documento de facturación electrónica.
class InvoicingDocumentStatusBadge extends StatelessWidget {
  /// Crea el badge.
  const new({required this.status, super.key});

  /// Estado del documento.
  final InvoicingDocumentStatus status;

  @override
  Widget build(BuildContext context) {
    final variant = switch (status) {
      InvoicingDocumentStatus.issued => TmBadgeVariant.success,
      InvoicingDocumentStatus.pending => TmBadgeVariant.neutral,
      InvoicingDocumentStatus.error => TmBadgeVariant.warning,
    };

    return TmBadge(label: status.label, variant: variant, style: TmBadgeStyle.soft);
  }
}
