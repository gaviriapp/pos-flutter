import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/printing/presentation/models/receipt_preview_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Vista previa del recibo de venta.
class ReceiptPreview extends StatelessWidget {
  /// Crea la vista previa.
  const new({
    required this.data,
    required this.showLogo,
    required this.showAddressAndPhone,
    required this.showUnitPrice,
    required this.showCashierName,
    required this.footerMessage,
    super.key,
  });

  /// Datos de la venta.
  final ReceiptPreviewData data;

  /// Si muestra el logo.
  final bool showLogo;

  /// Si muestra la dirección y el teléfono.
  final bool showAddressAndPhone;

  /// Si muestra el precio unitario.
  final bool showUnitPrice;

  /// Si muestra el nombre del cajero.
  final bool showCashierName;

  /// Mensaje al pie.
  final String footerMessage;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return TmOrderTicket(
      color: colors.background,
      padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.sm),
      toothWidth: 10,
      header: _ReceiptHeader(
        data: data,
        showLogo: showLogo,
        showAddressAndPhone: showAddressAndPhone,
        showCashierName: showCashierName,
      ),
      items: [
        for (final item in data.items) _ReceiptItemRow(item: item, showUnitPrice: showUnitPrice),
        _ReceiptTotalsBlock(data: data, footerMessage: footerMessage),
      ],
    );
  }
}

/// Encabezado del recibo.
class _ReceiptHeader extends StatelessWidget {
  const new({
    required this.data,
    required this.showLogo,
    required this.showAddressAndPhone,
    required this.showCashierName,
  });

  final ReceiptPreviewData data;
  final bool showLogo;
  final bool showAddressAndPhone;
  final bool showCashierName;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLogo) ...[
          Center(
            child: Icon(Icons.lunch_dining, size: TmSizes.iconXl, color: colors.textPrimary),
          ),
          const SizedBox(height: TmSpacing.xs),
        ],
        Text(
          data.businessName,
          textAlign: TextAlign.center,
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        if (showAddressAndPhone) ...[
          const SizedBox(height: TmSpacing.xxs),
          Text(
            '${data.address} · ${data.phone}',
            textAlign: TextAlign.center,
            style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
          ),
        ],
        const SizedBox(height: TmSpacing.sm),
        Text(
          'RECIBO DE VENTA',
          textAlign: TextAlign.center,
          style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          'Venta #${data.saleNumber} · ${data.time}',
          textAlign: TextAlign.center,
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
        if (showCashierName) ...[
          const SizedBox(height: TmSpacing.xxs),
          Text(
            'Atendido por: ${data.cashierName}',
            textAlign: TextAlign.center,
            style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
          ),
        ],
      ],
    );
  }
}

/// Fila de un ítem del recibo.
class _ReceiptItemRow extends StatelessWidget {
  const new({required this.item, required this.showUnitPrice});

  final ReceiptPreviewItemData item;
  final bool showUnitPrice;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${item.quantity} x ${item.name}', style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
              if (showUnitPrice) ...[
                const SizedBox(height: 2),
                Text(
                  '${_formatMoney(item.unitPrice)} c/u',
                  style: tm.textTheme.label.copyWith(color: colors.textTertiary),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.xs),
        Text(_formatMoney(item.total), style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
      ],
    );
  }
}

/// Bloque de totales y pie del recibo.
class _ReceiptTotalsBlock extends StatelessWidget {
  const new({required this.data, required this.footerMessage});

  final ReceiptPreviewData data;
  final String footerMessage;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const TmPerforatedDivider(),
        const SizedBox(height: TmSpacing.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                'Total',
                style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
            ),
            Text(
              _formatMoney(data.total),
              style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
          ],
        ),
        const SizedBox(height: TmSpacing.sm),
        Text('Pago: ${data.paymentLabel}', style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
        const SizedBox(height: TmSpacing.xxs),
        Text('Recibido ${_formatMoney(data.received)}', style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
        const SizedBox(height: TmSpacing.xxs),
        Text('Cambio ${_formatMoney(data.change)}', style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
        if (footerMessage.isNotEmpty) ...[
          const SizedBox(height: TmSpacing.md),
          Text(
            footerMessage,
            textAlign: TextAlign.center,
            style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary),
          ),
        ],
      ],
    );
  }
}

String _formatMoney(num value) => '\$${value.toCurrency(symbol: '')}';
