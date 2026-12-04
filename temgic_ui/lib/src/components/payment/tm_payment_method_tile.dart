import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';
import '../../foundations/tm_sizes.dart';
import '../display/tm_card.dart';
import '../selection/models/tm_select_item.dart';

/// Tile seleccionable de método de pago de TEMGIC UI.
///
/// Método individual (efectivo, tarjeta, transferencia...) basado en un
/// [TmSelectItem]. Úsalo dentro de `TmPaymentMethodSelector` o para layouts a
/// medida.
///
/// ## Ejemplo:
/// ```dart
/// TmPaymentMethodTile(
///   item: const TmSelectItem(id: 1, name: 'Efectivo', icon: Icons.payments_outlined),
///   selected: true,
///   onTap: () {},
/// )
/// ```
class TmPaymentMethodTile extends StatelessWidget {
  /// Método de pago
  final TmSelectItem item;

  /// Si está seleccionado
  final bool selected;

  /// Callback al tocar (null = sin interacción)
  final VoidCallback? onTap;

  /// Si el tile está habilitado (además de [TmSelectItem.enabled])
  final bool enabled;

  /// Si muestra el check cuando está seleccionado
  final bool showCheck;

  /// Padding interno
  final EdgeInsetsGeometry padding;

  const TmPaymentMethodTile({
    super.key,
    required this.item,
    this.selected = false,
    this.onTap,
    this.enabled = true,
    this.showCheck = true,
    this.padding = const EdgeInsets.all(TmSpacing.sm),
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isEnabled = enabled && item.enabled;

    return Opacity(
      opacity: isEnabled ? 1 : 0.5,
      child: TmCard(
        variant: TmCardVariant.outlined,
        selected: selected,
        onTap: isEnabled ? onTap : null,
        padding: padding,
        child: Row(
          children: [
            if (item.icon != null) ...[
              Icon(item.icon, size: TmSizes.iconMd, color: selected ? colors.primary : colors.iconSecondary),
              const SizedBox(width: TmSpacing.xs),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
                  ),
                  if (item.subtitle != null)
                    Text(
                      item.subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                    ),
                ],
              ),
            ),
            if (selected && showCheck) ...[
              const SizedBox(width: TmSpacing.xs),
              Icon(Icons.check_circle, size: TmSizes.iconMd, color: colors.primary),
            ],
          ],
        ),
      ),
    );
  }
}
