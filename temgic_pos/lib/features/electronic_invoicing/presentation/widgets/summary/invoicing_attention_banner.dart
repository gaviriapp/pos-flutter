import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Aviso de facturas con error de validación.
class InvoicingAttentionBanner extends StatelessWidget {
  /// Crea el aviso.
  const new({required this.errorCount, required this.onViewDocuments, super.key});

  /// Cantidad de facturas con error.
  final int errorCount;

  /// Callback para revisar los documentos.
  final VoidCallback onViewDocuments;

  @override
  Widget build(BuildContext context) {
    if (errorCount <= 0) {
      return const SizedBox.shrink();
    }

    final isSingle = errorCount == 1;
    final formattedCount = formatInvoicingNumber(errorCount);

    return TmBanner(
      title: isSingle ? '1 factura requiere atención' : '$formattedCount facturas requieren atención',
      message: isSingle
          ? 'Hay una factura con error de validación.'
          : 'Hay $formattedCount facturas con error de validación.',
      variant: TmBannerVariant.warning,
      style: TmBannerStyle.contained,
      action: TmButton(
        label: 'Ver documentos',
        variant: TmButtonVariant.outlined,
        size: TmButtonSize.small,
        onPressed: onViewDocuments,
      ),
    );
  }
}
