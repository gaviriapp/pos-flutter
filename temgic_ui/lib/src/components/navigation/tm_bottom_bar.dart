import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import 'models/tm_navigation_item.dart';

/// Bottom navigation bar con animación de íconos flotantes.
///
/// Cuando un ítem es seleccionado, el ícono se eleva con un gradiente
/// circular y el texto cambia de color. La selección es **controlada**
/// ([selectedIndex] + [onTap]), ideal para integrarlo con go_router.
///
/// ## Características:
/// - Animación de elevación del ícono seleccionado
/// - Gradiente circular en el ícono activo
/// - Sombra superior sutil y bordes redondeados superiores
///
/// ## Ejemplo:
/// ```dart
/// TmBottomBar(
///   items: const [
///     TmNavigationItem(label: 'Inicio', icon: Icons.home),
///     TmNavigationItem(label: 'Cuenta', icon: Icons.person),
///     TmNavigationItem(label: 'Ajustes', icon: Icons.settings),
///   ],
///   selectedIndex: 0,
///   onTap: (index) {},
/// )
/// ```
class TmBottomBar extends StatelessWidget {
  /// Ítems del bottom bar
  final List<TmNavigationItem> items;

  /// Índice seleccionado (controlado)
  final int selectedIndex;

  /// Callback cuando se toca un ítem
  final ValueChanged<int>? onTap;

  const TmBottomBar({super.key, required this.items, this.selectedIndex = 0, this.onTap})
    : assert(items.length >= 2, 'El bottom bar debe tener al menos 2 ítems');

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: tm.colors.surface,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(TmRadius.xl), topRight: Radius.circular(TmRadius.xl)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            spreadRadius: 0.5,
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(items.length, (index) {
          return _buildItem(context, index);
        }),
      ),
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final item = items[index];
    final isSelected = selectedIndex == index;
    final enabled = item.enabled;
    final canTap = enabled && onTap != null;

    return Expanded(
      child: SizedBox(
        height: 100,
        child: GestureDetector(
          onTap: canTap ? () => onTap!(index) : null,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // Ícono con animación de elevación
              AnimatedContainer(
                alignment: Alignment.bottomCenter,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                transform: isSelected ? Matrix4.translationValues(0, -40, 0) : Matrix4.translationValues(0, -18, 0),
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isSelected
                          ? LinearGradient(
                              colors: [colors.primary, colors.primaryHover],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            )
                          : null,
                    ),
                    child: Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            item.icon ?? Icons.circle_outlined,
                            size: 24,
                            color: !enabled
                                ? colors.iconDisabled
                                : isSelected
                                ? colors.onPrimary
                                : colors.iconSecondary,
                          ),
                          if (item.badge != null)
                            Positioned(
                              right: -6,
                              top: -4,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: enabled ? colors.error : colors.iconDisabled,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: colors.surface, width: 1.5),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Label con animación
              AnimatedContainer(
                alignment: Alignment.bottomCenter,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                transform: isSelected ? Matrix4.translationValues(0, -18, 0) : Matrix4.translationValues(0, -8, 0),
                child: Text(
                  item.label,
                  style: tm.textTheme.label.copyWith(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: !enabled
                        ? colors.textDisabled
                        : isSelected
                        ? colors.primary
                        : colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
