import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_icon_button.dart';
import '../selection/tm_quantity_input.dart';
import 'tm_note.dart';
import 'tm_perforated_divider.dart';

/// Ítem de un ticket/comanda de TEMGIC UI.
///
/// Muestra título (con badge), variación/modificador, cantidad y precio
/// opcional. El modo se deriva de los callbacks:
/// - [onQuantityChanged] != null → **editable** (mesero): stepper de cantidad
///   (con [onRemove] para eliminar) y precio a la derecha.
/// - [onQuantityChanged] == null → **solo lectura** (chef/KDS): badge de
///   cantidad prominente, sin controles.
///
/// El precio se oculta cuando [price] es null.
///
/// ## Ejemplos:
/// ```dart
/// // Mesero (editable, con precio)
/// TmTicketItem(
///   title: 'Crispy Chicken Tenders',
///   badge: const TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error),
///   variation: 'Dip (Garlic Mayo, BBQ Sauce)',
///   quantity: 2,
///   price: '\$16.00',
///   onQuantityChanged: (q) {},
///   onRemove: () {},
/// )
///
/// // Chef / KDS (solo lectura, sin precio)
/// TmTicketItem(
///   title: 'Fresh Lime',
///   badge: const TmBadge(label: 'Veg', variant: TmBadgeVariant.success),
///   variation: 'Cold Drink Type (Extra Juice, Iced)',
///   note: 'Sin cebolla',
///   quantity: 1,
///   showDivider: true,
/// )
/// ```
class TmTicketItem extends StatelessWidget {
  /// Nombre del ítem
  final String title;

  /// Badge junto al título (ej. `TmBadge` de veg/non-veg)
  final Widget? badge;

  /// Variación/modificador (texto en itálica debajo del título)
  final String? variation;

  /// Nota/instrucción especial del ítem (ej. `Sin cebolla`)
  final String? note;

  /// Widget custom para la nota del ítem (tiene prioridad sobre [note]).
  ///
  /// Permite editables, por ejemplo `TmNote(content: TmInput(...))`.
  final Widget? noteWidget;

  /// Cantidad
  final num quantity;

  /// Precio ya formateado (null = sin precio)
  final String? price;

  /// Callback al cambiar la cantidad (null = solo lectura)
  final ValueChanged<num>? onQuantityChanged;

  /// Callback para eliminar el ítem (null = sin botón)
  final VoidCallback? onRemove;

  /// Formato del badge de cantidad en modo solo lectura (default `2x`)
  final String Function(num quantity)? quantityLabel;

  /// Cantidad mínima (modo editable)
  final num minQuantity;

  /// Cantidad máxima (modo editable)
  final num maxQuantity;

  /// Si muestra un separador punteado al final
  final bool showDivider;

  const TmTicketItem({
    super.key,
    required this.title,
    this.badge,
    this.variation,
    this.note,
    this.noteWidget,
    this.quantity = 1,
    this.price,
    this.onQuantityChanged,
    this.onRemove,
    this.quantityLabel,
    this.minQuantity = 1,
    this.maxQuantity = 99,
    this.showDivider = false,
  });

  bool get _editable => onQuantityChanged != null;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildDetails(tm)),
            const SizedBox(width: TmSpacing.xs),
            _buildTrailing(context, tm),
          ],
        ),
        if (_editable || onRemove != null) ...[const SizedBox(height: TmSpacing.xs), _buildControls(context)],
        if (showDivider) ...[const SizedBox(height: TmSpacing.xs), const TmPerforatedDivider()],
      ],
    );
  }

  Widget _buildDetails(TmThemeData tm) {
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
              ),
            ),
            if (badge != null) ...[const SizedBox(width: TmSpacing.xs), badge!],
          ],
        ),
        if (variation != null) ...[
          const SizedBox(height: 2),
          Text(
            variation!,
            style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary, fontStyle: FontStyle.italic),
          ),
        ],
        if (noteWidget != null || note != null) ...[
          const SizedBox(height: TmSpacing.xxs),
          noteWidget ?? TmNote(message: note, style: TmNoteStyle.inline),
        ],
      ],
    );
  }

  Widget _buildTrailing(BuildContext context, TmThemeData tm) {
    final colors = tm.colors;
    final children = <Widget>[];

    if (!_editable) {
      children.add(_buildQuantityBadge(context, tm));
    }

    if (price != null) {
      children.add(
        Padding(
          padding: EdgeInsets.only(top: children.isEmpty ? 0 : TmSpacing.xxs),
          child: Text(price!, style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
        ),
      );
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.end, mainAxisSize: MainAxisSize.min, children: children);
  }

  Widget _buildQuantityBadge(BuildContext context, TmThemeData tm) {
    final colors = tm.colors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs + 2, vertical: TmSpacing.xxs),
      decoration: BoxDecoration(
        color: colors.primarySubtle,
        borderRadius: BorderRadius.circular(TmRadius.sm),
        border: Border.all(color: colors.primary),
      ),
      child: Text(_formatQuantity(quantity), style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary)),
    );
  }

  Widget _buildControls(BuildContext context) {
    return Row(
      children: [
        if (_editable)
          TmQuantityInput(value: quantity, min: minQuantity, max: maxQuantity, onChanged: onQuantityChanged),
        const Spacer(),
        if (onRemove != null)
          TmIconButton(
            icon: Icons.delete_outline,
            variant: TmButtonVariant.ghost,
            size: TmButtonSize.small,
            tooltip: 'Eliminar',
            onPressed: onRemove,
          ),
      ],
    );
  }

  String _formatQuantity(num value) {
    final custom = quantityLabel?.call(value);
    if (custom != null) {
      return custom;
    }

    final formatted = value % 1 == 0 ? value.toInt().toString() : value.toString();
    return '${formatted}x';
  }
}
