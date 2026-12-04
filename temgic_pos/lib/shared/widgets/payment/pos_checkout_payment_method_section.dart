import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_payment_method.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Selector segmentado de método de pago.
class PosCheckoutPaymentMethodSection extends StatelessWidget {
  /// Crea el [PosCheckoutPaymentMethodSection].
  const new({required this.paymentMethods, required this.selectedMethod, required this.onChanged, super.key});

  /// Métodos de pago disponibles.
  final List<PosPaymentMethod> paymentMethods;

  /// Método seleccionado.
  final PosPaymentMethod selectedMethod;

  /// Callback al cambiar el método.
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return TmSegmentedControl(
      bordered: false,
      backgroundColor: colors.surfaceVariant,
      expanded: true,
      items: [for (final method in paymentMethods) TmSelectItem(id: method.id, name: method.label)],
      value: selectedMethod.id,
      onChanged: onChanged,
    );
  }
}
