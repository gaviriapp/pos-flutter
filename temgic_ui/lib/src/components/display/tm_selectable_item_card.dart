import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../../foundations/typography/tm_font_weights.dart';
import '../common/tm_asset_image.dart';

/// Tarjeta horizontal seleccionable para ítems, categorías o filtros.
///
/// Se divide en dos secciones separadas por un divisor:
/// - **Izquierda**: área fija con fondo claro que aloja el recurso visual
///   ([icon] o [iconPath] `.svg`/`.png`, local o remoto).
/// - **Derecha**: [title] con un subrayado decorativo.
///
/// Estados:
/// - **Seleccionado**: barra vertical del color activo en el borde izquierdo,
///   fondo activo y texto en negrita con el color activo.
/// - **Inactivo**: sin barra, fondo inactivo y texto estándar.
///
/// Es **controlado**: recibe [isSelected] y notifica con [onTap]. Los colores
/// salen del tema por defecto y pueden sobrescribirse con los parámetros
/// opcionales.
///
/// ## Ejemplo:
/// ```dart
/// TmSelectableItemCard(
///   title: 'Postres',
///   icon: Icon(Icons.icecream_outlined),
///   isSelected: true,
///   onTap: () {},
/// )
/// ```
class TmSelectableItemCard extends StatelessWidget {
  /// Crea el [TmSelectableItemCard].
  const TmSelectableItemCard({
    super.key,
    required this.title,
    this.iconPath,
    this.icon,
    this.isSelected = false,
    this.onTap,
    this.activeColor,
    this.activeBackgroundColor,
    this.inactiveBackgroundColor,
    this.underlineColor,
    this.underlineWidth,
    this.iconAreaWidth,
    this.iconSize,
    this.height,
    this.radius,
    this.dense = false,
  });

  /// Nombre del ítem (ej. `Postres`, `Bebidas`, `Todos`).
  final String title;

  /// Ruta del recurso visual: `.svg` o `.png`, asset local o URL `http(s)`.
  /// Ignorado si [icon] no es null.
  final String? iconPath;

  /// Widget directo del recurso visual (tiene prioridad sobre [iconPath]).
  final Widget? icon;

  /// Si el ítem está seleccionado.
  final bool isSelected;

  /// Callback al tocar la tarjeta.
  final VoidCallback? onTap;

  /// Color principal del estado activo (barra, texto y subrayado).
  /// Por defecto `colors.primary`.
  final Color? activeColor;

  /// Fondo del estado activo. Por defecto `colors.primarySubtle`.
  final Color? activeBackgroundColor;

  /// Fondo del estado inactivo. Por defecto `colors.surfaceVariant`.
  final Color? inactiveBackgroundColor;

  /// Color del subrayado. Por defecto [activeColor] si está seleccionado,
  /// `colors.divider` si no.
  final Color? underlineColor;

  /// Ancho del subrayado parcial bajo las primeras letras del texto.
  /// Por defecto 32 (regular) o 24 (compacta).
  final double? underlineWidth;

  /// Ancho del área del recurso visual.
  /// Por defecto 64 (regular) o 48 (compacta).
  final double? iconAreaWidth;

  /// Tamaño del recurso visual.
  /// Por defecto `TmSizes.iconXl` (regular) o `TmSizes.iconLg` (compacta).
  final double? iconSize;

  /// Alto de la tarjeta. Por defecto 72 (regular) o 56 (compacta).
  final double? height;

  /// Radio de las esquinas.
  /// Por defecto `TmRadius.lg` (regular) o `TmRadius.md` (compacta).
  final double? radius;

  /// Variante compacta: reduce dimensiones, icono y tipografía.
  ///
  /// Los parámetros explícitos ([height], [iconAreaWidth], [iconSize],
  /// [underlineWidth] y [radius]) tienen prioridad sobre los valores de
  /// [dense].
  final bool dense;

  static const Duration _animationDuration = Duration(milliseconds: 180);

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final effectiveActiveColor = activeColor ?? colors.primary;
    final background = isSelected
        ? (activeBackgroundColor ?? colors.primarySubtle)
        : (inactiveBackgroundColor ?? colors.surfaceVariant);
    final effectiveUnderline = underlineColor ?? (isSelected ? effectiveActiveColor : colors.divider);
    final effectiveUnderlineWidth = underlineWidth ?? (dense ? 24.0 : 32.0);
    final effectiveIconAreaWidth = iconAreaWidth ?? (dense ? 48.0 : 64.0);
    final effectiveIconSize = iconSize ?? (dense ? TmSizes.iconLg : TmSizes.iconXl);
    final effectiveHeight = height ?? (dense ? 56.0 : 72.0);
    final effectiveRadius = radius ?? (dense ? TmRadius.md : TmRadius.lg);
    final contentPadding = dense ? TmSpacing.xs : TmSpacing.md;
    final iconPadding = dense ? TmSpacing.xs : TmSpacing.sm;
    final baseTextStyle = dense ? tm.textTheme.bodySM : tm.textTheme.bodyMedium;
    final textStyle = baseTextStyle.copyWith(
      color: isSelected ? effectiveActiveColor : colors.textPrimary,
      fontWeight: isSelected ? TmFontWeights.bold : TmFontWeights.medium,
    );

    return Semantics(
      selected: isSelected,
      button: onTap != null,
      child: AnimatedContainer(
        duration: _animationDuration,
        curve: Curves.easeOut,
        height: effectiveHeight,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(effectiveRadius),
          boxShadow: tm.shadows.sm,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            canRequestFocus: onTap != null,
            hoverColor: effectiveActiveColor.withValues(alpha: 0.05),
            focusColor: effectiveActiveColor.withValues(alpha: 0.08),
            splashColor: effectiveActiveColor.withValues(alpha: 0.1),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AnimatedContainer(
                  duration: _animationDuration,
                  curve: Curves.easeOut,
                  width: isSelected ? 4 : 0,
                  color: effectiveActiveColor,
                ),
                SizedBox(
                  width: effectiveIconAreaWidth,
                  child: ColoredBox(
                    color: colors.surface,
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(iconPadding),
                        child: _SelectableItemIcon(icon: icon, iconPath: iconPath, size: effectiveIconSize),
                      ),
                    ),
                  ),
                ),
                Container(width: 1, color: colors.divider),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: contentPadding),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: _animationDuration,
                          curve: Curves.easeOut,
                          style: textStyle,
                          child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        ),
                        const SizedBox(height: TmSpacing.xxs),
                        AnimatedContainer(
                          duration: _animationDuration,
                          curve: Curves.easeOut,
                          width: effectiveUnderlineWidth,
                          height: 2,
                          decoration: BoxDecoration(
                            color: effectiveUnderline,
                            borderRadius: BorderRadius.circular(TmRadius.full),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Recurso visual de [TmSelectableItemCard].
class _SelectableItemIcon extends StatelessWidget {
  const _SelectableItemIcon({required this.size, this.icon, this.iconPath});

  final Widget? icon;
  final String? iconPath;
  final double size;

  @override
  Widget build(BuildContext context) {
    final direct = icon;
    if (direct != null) {
      return direct;
    }

    final path = iconPath;
    if (path == null) {
      return const SizedBox.shrink();
    }

    return TmAssetImage(path: path, size: size);
  }
}
