import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_checkout_order_summary.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Resumen de la orden y totales del checkout.
class PosCheckoutOrderSummarySection extends StatelessWidget {
  /// Crea el [PosCheckoutOrderSummarySection].
  const new({required this.summary, super.key});

  /// Datos de la orden.
  final PosCheckoutOrderSummary summary;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final productLabel = summary.productCount == 1 ? '1 producto' : '${summary.productCount} productos';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$productLabel · ${summary.orderTypeLabel}',
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: TmSpacing.md),
        _SummaryRow(label: 'Productos', value: summary.productsTotal.toCurrency()),
        _SummaryRow(label: 'Empaques', value: summary.packagingTotal.toCurrency()),
        if (summary.deliveryTotal > 0) _SummaryRow(label: 'Domicilio', value: summary.deliveryTotal.toCurrency()),
        const SizedBox(height: TmSpacing.sm),
        Divider(height: 1, color: colors.divider),
        const SizedBox(height: TmSpacing.sm),
        Row(
          children: [
            Text(
              'Total',
              style: tm.textTheme.subheadingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
            const Spacer(),
            Text(
              summary.total.toCurrency(),
              style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
            ),
          ],
        ),
      ],
    );
  }
}

/// Fila de un concepto del resumen.
class _SummaryRow extends StatelessWidget {
  const new({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: TmSpacing.xxs),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
          ),
          Text(value, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
        ],
      ),
    );
  }
}
