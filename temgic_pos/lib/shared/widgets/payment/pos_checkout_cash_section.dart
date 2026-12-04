import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Captura de efectivo recibido y cálculo visual del cambio.
class PosCheckoutCashSection extends StatelessWidget {
  /// Crea el [PosCheckoutCashSection].
  const new({required this.controller, required this.change, required this.onChanged, super.key});

  /// Controlador del efectivo recibido.
  final TextEditingController controller;

  /// Diferencia entre el efectivo recibido y el total.
  ///
  /// Un valor negativo indica faltante.
  final int? change;

  /// Callback al cambiar el efectivo recibido.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final difference = change;
    final isMissing = difference != null && difference < 0;
    final changeLabel = isMissing ? 'Falta' : 'Cambio';
    final changeValue = difference?.abs() ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TmNumberInput(
          controller: controller,
          labelText: 'Efectivo recibido',
          hintText: '0',
          prefixIcon: Icon(Icons.payments_outlined, size: TmSizes.iconMd, color: colors.iconSecondary),
          onChanged: onChanged,
        ),
        const SizedBox(height: TmSpacing.md),
        Row(
          children: [
            Text(
              changeLabel,
              style: tm.textTheme.bodySemiBold.copyWith(color: isMissing ? colors.error : colors.textPrimary),
            ),
            const Spacer(),
            Text(
              changeValue.toCurrency(),
              style: tm.textTheme.headingLG.copyWith(
                fontWeight: TmFontWeights.bold,
                color: isMissing ? colors.error : colors.textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
