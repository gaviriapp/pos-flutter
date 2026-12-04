import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/documents/invoicing_document_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/documents/invoicing_document_status_badge.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel con el detalle de un documento electrónico.
class InvoicingDocumentDetailPanel extends StatelessWidget {
  /// Crea el panel.
  const new({
    required this.document,
    required this.onClose,
    required this.onCorrectData,
    required this.onViewSale,
    super.key,
  });

  /// Documento seleccionado.
  final InvoicingDocumentData document;

  /// Callback para cerrar el panel.
  final VoidCallback onClose;

  /// Callback para corregir los datos del documento.
  final VoidCallback onCorrectData;

  /// Callback para ver la venta asociada.
  final VoidCallback onViewSale;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      padding: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(TmSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Factura de la venta #${document.saleNumber}',
                    style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
                  ),
                ),
                TmIconButton(icon: Icons.close, tooltip: 'Cerrar', size: TmButtonSize.small, onPressed: onClose),
              ],
            ),
            const SizedBox(height: TmSpacing.xxs),
            Wrap(
              spacing: TmSpacing.xs,
              runSpacing: TmSpacing.xxs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  formatInvoicingDateTime(document.issuedAt),
                  style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                ),
                InvoicingDocumentStatusBadge(status: document.status),
              ],
            ),
            if (document.status == InvoicingDocumentStatus.error) ...[
              const SizedBox(height: TmSpacing.md),
              const TmBanner(
                title: 'No se pudo validar',
                message: 'Revisa el número de documento del cliente antes de volver a enviar.',
                variant: TmBannerVariant.warning,
                style: TmBannerStyle.contained,
              ),
            ],
            const SizedBox(height: TmSpacing.md),
            _DocumentInfoRow(label: 'Cliente', value: document.customerName),
            const SizedBox(height: TmSpacing.xs),
            _DocumentInfoRow(label: 'Total de la venta', value: document.total.toCurrency()),
            const SizedBox(height: TmSpacing.xs),
            _DocumentInfoRow(label: 'Número de factura', value: document.invoiceNumber ?? 'Sin asignar'),
            const SizedBox(height: TmSpacing.md),
            Row(
              children: [
                Expanded(
                  child: TmButton(label: 'Corregir datos', size: TmButtonSize.small, onPressed: onCorrectData),
                ),
                const SizedBox(width: TmSpacing.md),
                Expanded(
                  child: TmButton(
                    label: 'Ver venta',
                    variant: TmButtonVariant.outlined,
                    size: TmButtonSize.small,
                    onPressed: onViewSale,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DocumentInfoRow extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
        ),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          flex: 5,
          child: Text(value, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
        ),
      ],
    );
  }
}
