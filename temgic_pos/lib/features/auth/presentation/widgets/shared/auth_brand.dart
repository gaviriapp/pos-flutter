import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Marca MiPOS compartida por login y registro.
class AuthBrand extends StatelessWidget {
  /// Crea la marca.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(TmRadius.md)),
          child: Icon(Icons.receipt_long_outlined, color: colors.onPrimary, size: 28),
        ),
        const SizedBox(width: TmSpacing.sm),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'MiPOS',
              style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.primary),
            ),
            Container(
              width: 52,
              height: 2,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(TmRadius.full)),
            ),
          ],
        ),
      ],
    );
  }
}
