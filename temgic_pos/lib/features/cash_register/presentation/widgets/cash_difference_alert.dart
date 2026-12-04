import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Alerta de diferencia entre el efectivo contado y el esperado.
///
/// Un valor negativo indica faltante, uno positivo indica sobrante y cero
/// indica que la caja cuadra.
class CashDifferenceAlert extends StatelessWidget {
  /// Crea el [CashDifferenceAlert].
  const new({required this.difference, super.key});

  /// Diferencia calculada como `contado - esperado`.
  final int difference;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isBalanced = difference == 0;
    final isMissing = difference < 0;
    final accent = isBalanced ? colors.success : colors.error;
    final background = isBalanced ? colors.successSubtle : colors.errorSubtle;

    final String headline;
    if (isBalanced) {
      headline = 'La caja cuadra';
    } else if (isMissing) {
      headline = 'Faltan ${difference.abs().toCurrency()}';
    } else {
      headline = 'Sobran ${difference.toCurrency()}';
    }

    final String message;
    if (isBalanced) {
      message = 'El efectivo contado coincide con el esperado.';
    } else {
      message = 'Diferencia frente al efectivo esperado.';
    }

    return Container(
      padding: const EdgeInsets.all(TmSpacing.md),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(TmRadius.md),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isBalanced ? Icons.check_circle_outline : Icons.warning_amber_rounded,
            size: TmSizes.iconLg,
            color: accent,
          ),
          const SizedBox(width: TmSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(headline, style: tm.textTheme.bodySemiBold.copyWith(color: accent)),
                const SizedBox(height: TmSpacing.xxs),
                Text(message, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
