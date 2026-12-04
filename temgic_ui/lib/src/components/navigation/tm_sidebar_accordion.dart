import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../../foundations/typography/tm_font_weights.dart';
import 'models/tm_sidebar_section.dart';

/// Barra lateral de navegación con secciones expandibles (acordeón).
///
/// Es un componente **controlado**: el estado [TmSidebarSection.isOpen] lo
/// administra el padre. Cada interacción se notifica con [onToggleSection] o
/// [onSelectItem] y el consumidor vuelve a construir [sections] con el estado
/// actualizado.
///
/// Los ítems no conocen rutas ni acciones: solo exponen un [TmSidebarItem.id].
/// El consumidor decide qué hacer con ese id (navegar, abrir un detalle, etc.).
///
/// El ancho se define con [width] y el componente ocupa toda la altura
/// disponible; debe vivir en un contenedor con altura acotada (por ejemplo un
/// `Row` con `crossAxisAlignment: CrossAxisAlignment.stretch`).
///
/// ## Ejemplo:
/// ```dart
/// TmSidebarAccordion(
///   activeItemId: 'productos',
///   sections: const [
///     TmSidebarSection(
///       id: 'catalogo',
///       title: 'Catálogo',
///       icon: Icons.inventory_2_outlined,
///       isOpen: true,
///       items: [
///         TmSidebarItem(id: 'categorias', label: 'Categorías'),
///         TmSidebarItem(id: 'productos', label: 'Productos'),
///       ],
///     ),
///   ],
///   onToggleSection: (sectionId) {},
///   onSelectItem: (itemId) {},
/// )
/// ```
class TmSidebarAccordion extends StatelessWidget {
  /// Crea la barra lateral.
  const TmSidebarAccordion({
    super.key,
    required this.sections,
    this.activeItemId,
    this.onToggleSection,
    this.onSelectItem,
    this.width = 280,
    this.header,
    this.footer,
    this.padding = const EdgeInsets.symmetric(vertical: TmSpacing.xs),
    this.backgroundColor,
    this.sectionForegroundColor,
    this.itemForegroundColor,
    this.activeItemBackgroundColor,
    this.activeItemForegroundColor,
    this.disabledForegroundColor,
    this.hoverColor,
    this.borderSide,
    this.sectionTextStyle,
    this.itemTextStyle,
    this.activeItemTextStyle,
    this.sectionIconSize = TmSizes.iconMd,
    this.chevronSize = TmSizes.iconMd,
    this.chevronIcon = Icons.chevron_right,
    this.itemIconSize = TmSizes.iconMd,
    this.itemIndent = TmSpacing.lg,
    this.itemBorderRadius = TmRadius.sm,
    this.animationDuration = const Duration(milliseconds: 200),
    this.animationCurve = Curves.easeInOut,
  });

  /// Secciones del acordeón.
  final List<TmSidebarSection> sections;

  /// Id del ítem activo.
  final String? activeItemId;

  /// Se llama al expandir o colapsar una sección con su id.
  final ValueChanged<String>? onToggleSection;

  /// Se llama al seleccionar un ítem con su id.
  final ValueChanged<String>? onSelectItem;

  /// Ancho del panel.
  final double width;

  /// Widget opcional en la parte superior.
  final Widget? header;

  /// Widget opcional en la parte inferior.
  final Widget? footer;

  /// Padding interno del listado de secciones.
  final EdgeInsetsGeometry padding;

  /// Fondo del panel. Default `colors.surface`.
  final Color? backgroundColor;

  /// Color de iconos, títulos y chevrons de las secciones.
  ///
  /// Default `colors.primary`.
  final Color? sectionForegroundColor;

  /// Color de los ítems inactivos. Default `colors.textSecondary`.
  final Color? itemForegroundColor;

  /// Fondo del ítem activo. Default `colors.primarySubtle`.
  final Color? activeItemBackgroundColor;

  /// Color del texto e icono del ítem activo. Default `colors.primary`.
  final Color? activeItemForegroundColor;

  /// Color de secciones e ítems deshabilitados. Default `colors.textDisabled`.
  final Color? disabledForegroundColor;

  /// Color de hover. Default `colors.primary` con 4% de opacidad.
  final Color? hoverColor;

  /// Borde derecho del panel. Default `colors.divider`.
  ///
  /// Usa `BorderSide.none` para ocultarlo.
  final BorderSide? borderSide;

  /// Estilo del título de sección. Default `textTheme.subheadingSM` semibold.
  final TextStyle? sectionTextStyle;

  /// Estilo de los ítems inactivos. Default `textTheme.bodySM`.
  final TextStyle? itemTextStyle;

  /// Estilo del ítem activo. Default `textTheme.bodySMMedium` semibold.
  final TextStyle? activeItemTextStyle;

  /// Tamaño del icono de sección.
  final double sectionIconSize;

  /// Tamaño del chevron.
  final double chevronSize;

  /// Icono del chevron. Se rota 90° cuando la sección está abierta.
  final IconData chevronIcon;

  /// Tamaño del icono de los ítems.
  final double itemIconSize;

  /// Sangría izquierda de los submenús.
  final double itemIndent;

  /// Radio de las esquinas de los ítems.
  final double itemBorderRadius;

  /// Duración de la animación de expandir/colapsar.
  final Duration animationDuration;

  /// Curva de la animación de expandir/colapsar.
  final Curve animationCurve;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final style = _SidebarAccordionStyle(
      sectionForegroundColor: sectionForegroundColor ?? colors.primary,
      itemForegroundColor: itemForegroundColor ?? colors.textSecondary,
      activeItemBackgroundColor: activeItemBackgroundColor ?? colors.primarySubtle,
      activeItemForegroundColor: activeItemForegroundColor ?? colors.primary,
      disabledForegroundColor: disabledForegroundColor ?? colors.textDisabled,
      hoverColor: hoverColor ?? colors.primary.withValues(alpha: 0.04),
      sectionTextStyle: sectionTextStyle ?? tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.semiBold),
      itemTextStyle: itemTextStyle ?? tm.textTheme.bodySM,
      activeItemTextStyle:
          activeItemTextStyle ?? tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.semiBold),
      sectionIconSize: sectionIconSize,
      chevronSize: chevronSize,
      chevronIcon: chevronIcon,
      itemIconSize: itemIconSize,
      itemIndent: itemIndent,
      itemBorderRadius: itemBorderRadius,
      animationDuration: animationDuration,
      animationCurve: animationCurve,
    );

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.surface,
        border: Border(right: borderSide ?? BorderSide(color: colors.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) Padding(padding: const EdgeInsets.all(TmSpacing.md), child: header),
          Expanded(
            child: ListView.builder(
              padding: padding,
              itemCount: sections.length,
              itemBuilder: (context, index) {
                final section = sections[index];
                return _SidebarSectionView(
                  key: ValueKey('tm-sidebar-section-${section.id}'),
                  section: section,
                  activeItemId: activeItemId,
                  style: style,
                  onToggleSection: onToggleSection,
                  onSelectItem: onSelectItem,
                );
              },
            ),
          ),
          if (footer != null) Padding(padding: const EdgeInsets.all(TmSpacing.md), child: footer),
        ],
      ),
    );
  }
}

/// Estilos resueltos de [TmSidebarAccordion].
class _SidebarAccordionStyle {
  const _SidebarAccordionStyle({
    required this.sectionForegroundColor,
    required this.itemForegroundColor,
    required this.activeItemBackgroundColor,
    required this.activeItemForegroundColor,
    required this.disabledForegroundColor,
    required this.hoverColor,
    required this.sectionTextStyle,
    required this.itemTextStyle,
    required this.activeItemTextStyle,
    required this.sectionIconSize,
    required this.chevronSize,
    required this.chevronIcon,
    required this.itemIconSize,
    required this.itemIndent,
    required this.itemBorderRadius,
    required this.animationDuration,
    required this.animationCurve,
  });

  final Color sectionForegroundColor;
  final Color itemForegroundColor;
  final Color activeItemBackgroundColor;
  final Color activeItemForegroundColor;
  final Color disabledForegroundColor;
  final Color hoverColor;
  final TextStyle sectionTextStyle;
  final TextStyle itemTextStyle;
  final TextStyle activeItemTextStyle;
  final double sectionIconSize;
  final double chevronSize;
  final IconData chevronIcon;
  final double itemIconSize;
  final double itemIndent;
  final double itemBorderRadius;
  final Duration animationDuration;
  final Curve animationCurve;
}

/// Sección con su header y su submenú animado.
class _SidebarSectionView extends StatelessWidget {
  const _SidebarSectionView({
    required this.section,
    required this.activeItemId,
    required this.style,
    required this.onToggleSection,
    required this.onSelectItem,
    super.key,
  });

  final TmSidebarSection section;
  final String? activeItemId;
  final _SidebarAccordionStyle style;
  final ValueChanged<String>? onToggleSection;
  final ValueChanged<String>? onSelectItem;

  bool get _canToggle => section.enabled && section.hasItems && onToggleSection != null;

  @override
  Widget build(BuildContext context) {
    final foreground = section.enabled ? style.sectionForegroundColor : style.disabledForegroundColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: TmSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: _canToggle,
            expanded: section.isOpen,
            enabled: section.enabled,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _canToggle ? () => onToggleSection!(section.id) : null,
                hoverColor: style.hoverColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
                  child: Row(
                    children: [
                      if (section.icon != null) ...[
                        Icon(section.icon, size: style.sectionIconSize, color: foreground),
                        const SizedBox(width: TmSpacing.sm),
                      ],
                      Expanded(
                        child: Text(
                          section.title,
                          overflow: TextOverflow.ellipsis,
                          style: style.sectionTextStyle.copyWith(color: foreground),
                        ),
                      ),
                      if (section.hasItems)
                        AnimatedRotation(
                          turns: section.isOpen ? 0.25 : 0,
                          duration: style.animationDuration,
                          curve: style.animationCurve,
                          child: Icon(style.chevronIcon, size: style.chevronSize, color: foreground),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: style.animationDuration,
            curve: style.animationCurve,
            alignment: Alignment.topCenter,
            child: section.isOpen && section.hasItems
                ? _SidebarSubmenu(
                    items: section.items,
                    activeItemId: activeItemId,
                    style: style,
                    onSelectItem: onSelectItem,
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// Submenú de una sección.
class _SidebarSubmenu extends StatelessWidget {
  const _SidebarSubmenu({
    required this.items,
    required this.activeItemId,
    required this.style,
    required this.onSelectItem,
  });

  final List<TmSidebarItem> items;
  final String? activeItemId;
  final _SidebarAccordionStyle style;
  final ValueChanged<String>? onSelectItem;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: style.itemIndent, right: TmSpacing.md, bottom: TmSpacing.xs),
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            if (index > 0) const SizedBox(height: TmSpacing.xxs),
            _SidebarMenuItem(
              key: ValueKey('tm-sidebar-item-${items[index].id}'),
              item: items[index],
              selected: items[index].id == activeItemId,
              style: style,
              onSelectItem: onSelectItem,
            ),
          ],
        ],
      ),
    );
  }
}

/// Ítem de submenú.
class _SidebarMenuItem extends StatelessWidget {
  const _SidebarMenuItem({
    required this.item,
    required this.selected,
    required this.style,
    required this.onSelectItem,
    super.key,
  });

  final TmSidebarItem item;
  final bool selected;
  final _SidebarAccordionStyle style;
  final ValueChanged<String>? onSelectItem;

  @override
  Widget build(BuildContext context) {
    final foreground = !item.enabled
        ? style.disabledForegroundColor
        : selected
        ? style.activeItemForegroundColor
        : style.itemForegroundColor;
    final textStyle = selected ? style.activeItemTextStyle : style.itemTextStyle;
    final borderRadius = BorderRadius.circular(style.itemBorderRadius);

    return Semantics(
      button: true,
      selected: selected,
      enabled: item.enabled,
      child: Material(
        color: selected ? style.activeItemBackgroundColor : Colors.transparent,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: item.enabled ? () => onSelectItem?.call(item.id) : null,
          borderRadius: borderRadius,
          hoverColor: style.hoverColor,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: TmSpacing.sm, vertical: TmSpacing.xs),
            child: Row(
              children: [
                if (item.icon != null) ...[
                  Icon(item.icon, size: style.itemIconSize, color: foreground),
                  const SizedBox(width: TmSpacing.sm),
                ],
                Expanded(
                  child: Text(
                    item.label,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle.copyWith(color: foreground),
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
