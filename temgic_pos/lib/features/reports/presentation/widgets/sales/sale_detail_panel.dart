import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/reports/presentation/models/sales/sales_report_models.dart';
import 'package:temgic_pos/features/reports/presentation/utils/report_formatters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/sales/document_status_badge.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Panel lateral con el detalle de la venta seleccionada.
class SaleDetailPanel extends StatelessWidget {
  /// Crea el panel.
  const new({
    required this.transaction,
    required this.detail,
    required this.onDownloadPdf,
    required this.onResend,
    super.key,
  });

  /// Transacción seleccionada.
  final SalesTransactionData? transaction;

  /// Detalle de la transacción.
  final SalesSaleDetailData? detail;

  /// Callback para descargar el PDF.
  final VoidCallback onDownloadPdf;

  /// Callback para reenviar la factura.
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    final selectedTransaction = transaction;
    final selectedDetail = detail;

    return ContentPanel(
      padding: EdgeInsets.zero,
      child: selectedTransaction == null || selectedDetail == null
          ? const Center(
              child: TmEmptyState(
                icon: Icons.receipt_long_outlined,
                title: 'Selecciona una venta',
                description: 'Elige una venta de la tabla para ver el detalle.',
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(TmSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SaleDetailHeader(transaction: selectedTransaction),
                  const SizedBox(height: TmSpacing.md),
                  const Divider(height: 1),
                  const SizedBox(height: TmSpacing.md),
                  _SaleItemsSection(items: selectedDetail.items),
                  const SizedBox(height: TmSpacing.md),
                  const Divider(height: 1),
                  const SizedBox(height: TmSpacing.md),
                  _SaleTotalsSection(detail: selectedDetail),
                  const SizedBox(height: TmSpacing.md),
                  const Divider(height: 1),
                  const SizedBox(height: TmSpacing.md),
                  _SaleInvoiceSection(invoice: selectedDetail.invoice),
                  const SizedBox(height: TmSpacing.lg),
                  _SaleActions(onDownloadPdf: onDownloadPdf, onResend: onResend),
                ],
              ),
            ),
    );
  }
}

class _SaleDetailHeader extends StatelessWidget {
  const new({required this.transaction});

  final SalesTransactionData transaction;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Venta #${transaction.number}',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
            ),
            TmBadge(
              label: transaction.paid ? 'Pagada' : 'Pendiente',
              variant: transaction.paid ? TmBadgeVariant.success : TmBadgeVariant.warning,
              style: TmBadgeStyle.soft,
            ),
          ],
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          formatReportDateTime(transaction.dateTime),
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: TmSpacing.sm),
        Wrap(
          spacing: TmSpacing.xs,
          runSpacing: TmSpacing.xs,
          children: [
            TmBadge(label: transaction.orderLabel, style: TmBadgeStyle.soft),
            TmBadge(label: transaction.paymentMethod.label, style: TmBadgeStyle.soft),
          ],
        ),
      ],
    );
  }
}

class _SaleItemsSection extends StatelessWidget {
  const new({required this.items});

  final List<SalesSaleItemData> items;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Productos',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.sm),
        for (final item in items) ...[
          _SaleItemRow(item: item),
          if (item != items.last) const SizedBox(height: TmSpacing.sm),
        ],
      ],
    );
  }
}

class _SaleItemRow extends StatelessWidget {
  const new({required this.item});

  final SalesSaleItemData item;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 28,
          child: Text('${item.quantity}x', style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary)),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.name, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
              Text(item.unitPrice.toCurrency(), style: tm.textTheme.label.copyWith(color: colors.textSecondary)),
            ],
          ),
        ),
        Text(item.subtotal.toCurrency(), style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
      ],
    );
  }
}

class _SaleTotalsSection extends StatelessWidget {
  const new({required this.detail});

  final SalesSaleDetailData detail;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      children: [
        _TotalLine(label: 'Subtotal', value: detail.subtotal.toCurrency()),
        const SizedBox(height: TmSpacing.xxs),
        _TotalLine(label: 'Recibido', value: detail.cashReceived.toCurrency()),
        const SizedBox(height: TmSpacing.xxs),
        _TotalLine(label: 'Cambio', value: detail.change.toCurrency(), valueColor: colors.success),
        const SizedBox(height: TmSpacing.xs),
        Divider(height: 1, color: colors.divider),
        const SizedBox(height: TmSpacing.xs),
        _TotalLine(
          label: 'Total',
          value: detail.subtotal.toCurrency(),
          style: tm.textTheme.bodySemiBold.copyWith(fontWeight: TmFontWeights.bold, color: colors.primary),
        ),
      ],
    );
  }
}

class _TotalLine extends StatelessWidget {
  const new({required this.label, required this.value, this.valueColor, this.style});

  final String label;
  final String value;
  final Color? valueColor;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
        ),
        Text(value, style: style ?? tm.textTheme.bodySMMedium.copyWith(color: valueColor ?? colors.textPrimary)),
      ],
    );
  }
}

class _SaleInvoiceSection extends StatelessWidget {
  const new({required this.invoice});

  final SalesInvoiceData invoice;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Facturación electrónica',
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.sm),
        Row(
          children: [
            DocumentStatusBadge(status: invoice.status),
            const SizedBox(width: TmSpacing.xs),
            Text(invoice.number, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
          ],
        ),
        const SizedBox(height: TmSpacing.sm),
        _InvoiceLine(label: 'Cliente', value: invoice.customerName),
        _InvoiceLine(label: 'Documento', value: '${invoice.documentType} ${invoice.documentNumber}'),
        _InvoiceLine(label: 'Correo', value: invoice.email),
      ],
    );
  }
}

class _InvoiceLine extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.only(bottom: TmSpacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(label, style: tm.textTheme.label.copyWith(color: colors.textSecondary)),
          ),
          Expanded(
            child: Text(value, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
          ),
        ],
      ),
    );
  }
}

class _SaleActions extends StatelessWidget {
  const new({required this.onDownloadPdf, required this.onResend});

  final VoidCallback onDownloadPdf;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TmButton(
            label: 'Descargar PDF',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            prefixIcon: const Icon(Icons.download_outlined),
            onPressed: onDownloadPdf,
          ),
        ),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: TmButton(
            label: 'Reenviar',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            prefixIcon: const Icon(Icons.send_outlined),
            onPressed: onResend,
          ),
        ),
      ],
    );
  }
}
