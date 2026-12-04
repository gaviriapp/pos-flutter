import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Badge visual para el estado del documento de una venta.
class DocumentStatusBadge extends StatelessWidget {
  /// Crea el badge.
  const new({required this.status, super.key});

  /// Estado del documento.
  final SalesDocumentStatus status;

  @override
  Widget build(BuildContext context) {
    final variant = switch (status) {
      SalesDocumentStatus.issued => TmBadgeVariant.success,
      SalesDocumentStatus.pending => TmBadgeVariant.warning,
      SalesDocumentStatus.error => TmBadgeVariant.error,
    };
    return TmBadge(label: status.label, variant: variant, style: TmBadgeStyle.soft);
  }
}
