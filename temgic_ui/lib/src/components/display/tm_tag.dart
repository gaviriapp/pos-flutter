import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';

/// Estilos de [TmTag].
enum TmTagStyle {
  /// Fondo alternativo sin borde
  soft,

  /// Fondo transparente con borde
  outlined,
}

/// Tag de TEMGIC UI para categorías.
///
/// Para estados usa [TmBadge].
///
/// ## Ejemplo:
/// ```dart
/// TmTag(
///   label: 'Electrónica',
///   icon: Icons.local_offer_outlined,
///   onRemove: () {},
/// )
/// ```
class TmTag extends StatelessWidget {
  /// Texto del tag
  final String label;

  /// Estilo visual
  final TmTagStyle style;

  /// Ícono opcional a la izquierda
  final IconData? icon;

  /// Callback para quitar el tag (muestra el botón de cerrar)
  final VoidCallback? onRemove;

  const TmTag({super.key, required this.label, this.style = TmTagStyle.soft, this.icon, this.onRemove});

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final background = style == TmTagStyle.soft ? colors.surfaceVariant : Colors.transparent;
    final border = style == TmTagStyle.outlined ? Border.all(color: colors.border) : null;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs, vertical: TmSpacing.xxs),
      decoration: BoxDecoration(color: background, border: border, borderRadius: BorderRadius.circular(TmRadius.sm)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: TmSizes.iconSm, color: colors.iconSecondary),
            const SizedBox(width: TmSpacing.xxs),
          ],
          Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
          if (onRemove != null) ...[
            const SizedBox(width: TmSpacing.xxs),
            GestureDetector(
              onTap: onRemove,
              child: Icon(Icons.close, size: TmSizes.iconSm, color: colors.iconSecondary),
            ),
          ],
        ],
      ),
    );
  }
}
