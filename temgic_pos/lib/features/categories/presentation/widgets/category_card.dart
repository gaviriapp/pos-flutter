import 'package:flutter/material.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tarjeta seleccionable de una categoría del catálogo.
class CategoryCard extends StatelessWidget {
  /// Crea el [CategoryCard].
  const new({
    required this.category,
    required this.productCount,
    required this.selected,
    required this.onTap,
    this.showStatus = true,
    super.key,
  });

  /// Categoría a mostrar.
  final ProductCategory category;

  /// Cantidad de productos de la categoría.
  final int productCount;

  /// Si la categoría está seleccionada.
  final bool selected;

  /// Callback al tocar la tarjeta.
  final VoidCallback onTap;

  /// Si muestra el badge de estado.
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final productLabel = productCount == 1 ? 'producto' : 'productos';

    return TmCard(
      variant: TmCardVariant.outlined,
      selected: selected,
      onTap: onTap,
      padding: const EdgeInsets.all(TmSpacing.sm),
      child: Row(
        children: [
          Container(
            width: TmSizes.controlLg,
            height: TmSizes.controlLg,
            decoration: BoxDecoration(color: colors.primarySubtle, borderRadius: BorderRadius.circular(TmRadius.sm)),
            child: Icon(Icons.category_outlined, size: TmSizes.iconMd, color: colors.primary),
          ),
          const SizedBox(width: TmSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
                ),
                const SizedBox(height: TmSpacing.xxs),
                Row(
                  children: [
                    TmBadge.count(label: '$productCount', variant: TmBadgeVariant.neutral, style: TmBadgeStyle.soft),
                    const SizedBox(width: TmSpacing.xxs),
                    Text(productLabel, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
                  ],
                ),
              ],
            ),
          ),
          if (showStatus) ...[
            const SizedBox(width: TmSpacing.xs),
            TmBadge(
              label: category.active ? 'Activa' : 'Inactiva',
              variant: category.active ? TmBadgeVariant.success : TmBadgeVariant.neutral,
              style: TmBadgeStyle.soft,
            ),
          ],
        ],
      ),
    );
  }
}
