import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_icon_button.dart';
import 'tm_card.dart';

/// Card de producto de TEMGIC UI (catálogos, POS, e-commerce).
///
/// Muestra imagen opcional (con badges), título, descripción, precio y una
/// acción de agregar. La app formatea el precio y reutiliza `TmBadge` para los
/// badges.
///
/// ## Ejemplo:
/// ```dart
/// TmProductCard(
///   title: 'Crispy Chicken Tenders',
///   description: 'Golden fried breast tenders with dip',
///   price: '\$8.00',
///   priceLabel: 'Precio',
///   image: const Text('🍗', style: TextStyle(fontSize: 48)),
///   badge: const TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error),
///   trailingBadge: const TmBadge(label: 'Popular', style: TmBadgeStyle.soft),
///   onTap: () {},
///   onAdd: () {},
/// )
/// ```
class TmProductCard extends StatelessWidget {
  /// Título del producto
  final String title;

  /// Descripción corta (opcional)
  final String? description;

  /// Precio ya formateado por la app (ej. `\$8.00`)
  final String? price;

  /// Label sobre el precio (ej. `Precio`)
  final String? priceLabel;

  /// Imagen o widget visual (opcional; si es null se oculta el área)
  final Widget? image;

  /// Badge arriba a la izquierda (ej. `TmBadge`)
  final Widget? badge;

  /// Badge arriba a la derecha (ej. `TmBadge`)
  final Widget? trailingBadge;

  /// Callback al tocar la card
  final VoidCallback? onTap;

  /// Callback de agregar (si es null no se muestra el botón)
  final VoidCallback? onAdd;

  /// Ícono del botón de agregar
  final IconData addIcon;

  /// Tooltip del botón de agregar
  final String? addTooltip;

  /// Alto del área visual
  final double imageHeight;

  /// Ancho de la card
  final double? width;

  const TmProductCard({
    super.key,
    required this.title,
    this.description,
    this.price,
    this.priceLabel,
    this.image,
    this.badge,
    this.trailingBadge,
    this.onTap,
    this.onAdd,
    this.addIcon = Icons.add,
    this.addTooltip = 'Agregar',
    this.imageHeight = 128,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return TmCard(
      variant: TmCardVariant.outlined,
      padding: const EdgeInsets.all(TmSpacing.sm),
      radius: TmRadius.lg,
      width: width,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (image != null) ...[_buildImage(context, tm), const SizedBox(height: TmSpacing.sm)],
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary),
          ),
          if (description != null) ...[
            const SizedBox(height: 2),
            Text(
              description!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
          ],
          if (price != null) ...[
            const SizedBox(height: TmSpacing.sm),
            Divider(height: 1, color: colors.divider),
            const SizedBox(height: TmSpacing.xs),
            _buildPriceRow(context, tm),
          ],
        ],
      ),
    );
  }

  Widget _buildImage(BuildContext context, TmThemeData tm) {
    final colors = tm.colors;

    return ClipRRect(
      borderRadius: BorderRadius.circular(TmRadius.md),
      child: SizedBox(
        height: imageHeight,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: colors.surfaceVariant),
            Center(child: image!),
            if (badge != null) Positioned(top: TmSpacing.xs, left: TmSpacing.xs, child: badge!),
            if (trailingBadge != null) Positioned(top: TmSpacing.xs, right: TmSpacing.xs, child: trailingBadge!),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(BuildContext context, TmThemeData tm) {
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (priceLabel != null) Text(priceLabel!, style: tm.textTheme.label.copyWith(color: colors.textTertiary)),
              Text(price!, style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
            ],
          ),
        ),
        if (onAdd != null)
          TmIconButton(
            icon: addIcon,
            tooltip: addTooltip,
            variant: TmButtonVariant.primary,
            size: TmButtonSize.small,
            onPressed: onAdd,
          ),
      ],
    );
  }
}
