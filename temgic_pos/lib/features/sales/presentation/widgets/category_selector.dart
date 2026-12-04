import 'package:flutter/material.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_pos/features/sales/data/mock_categories.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Categorías del menú de Vender en tarjetas compactas.
///
/// Se acomodan horizontalmente y bajan de fila cuando no caben. Las categorías
/// con [MockCategory.iconPath] usan el asset SVG/PNG; si no tienen ruta, se
/// muestra un icono Material como respaldo.
class CategorySelector extends StatelessWidget {
  /// Crea el [CategorySelector].
  const new({required this.categories, required this.selectedId, required this.onSelected, super.key});

  /// Categorías disponibles.
  final List<MockCategory> categories;

  /// Id de la categoría seleccionada.
  final String selectedId;

  /// Callback al seleccionar una categoría.
  final ValueChanged<String> onSelected;

  static const double _cardWidth = 180;

  static const Map<String, IconData> _fallbackIcons = {
    'all': Icons.restaurant_menu,
    'mains': Icons.lunch_dining_outlined,
    'starters': Icons.fastfood_outlined,
    'drinks': Icons.local_cafe_outlined,
    'desserts': Icons.icecream_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Wrap(
      spacing: TmSpacing.md,
      runSpacing: TmSpacing.md,
      children: [
        for (final category in categories)
          SizedBox(
            width: _cardWidth,
            child: TmSelectableItemCard(
              title: category.name,
              iconPath: category.iconPath,
              icon: category.iconPath == null
                  ? Icon(
                      _fallbackIcons[category.id] ?? Icons.category_outlined,
                      size: TmSizes.iconLg,
                      color: colors.primary,
                    )
                  : null,
              isSelected: category.id == selectedId,
              dense: true,
              activeBackgroundColor: AppTheme.categoryCardActive,
              inactiveBackgroundColor: AppTheme.categoryCardInactive,
              onTap: () => onSelected(category.id),
            ),
          ),
      ],
    );
  }
}
