import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/layout/pos_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modo visual del shell.
enum PosShellMode {
  /// Shell de venta: muestra tabs y logo.
  sell,

  /// Shell de configuración: muestra título y sidebar.
  settings,
}

/// Barra superior compartida por los shells de venta y configuración.
///
/// En [PosShellMode.sell] muestra las tabs de secciones; en
/// [PosShellMode.settings] oculta las tabs y el logo, y muestra [title].
/// Las dos acciones de la derecha alternan entre ambos shells.
class PosTopBar extends StatelessWidget implements PreferredSizeWidget {
  /// Crea la barra superior.
  const new({
    required this.mode,
    required this.onSellTap,
    required this.onSettingsTap,
    this.sections = const [],
    this.selectedIndex = 0,
    this.onSectionSelected,
    this.title,
    this.userName = posShellUserName,
    super.key,
  });

  /// Alto de la barra.
  static const double height = 70;

  /// Color de la tab seleccionada.
  static const Color selectedTabColor = Color(0xFFDF4E4E);

  /// Modo actual.
  final PosShellMode mode;

  /// Callback de la acción "Vender".
  final VoidCallback onSellTap;

  /// Callback de la acción "Configuración".
  final VoidCallback onSettingsTap;

  /// Tabs del modo venta.
  final List<String> sections;

  /// Índice de la tab seleccionada.
  final int selectedIndex;

  /// Callback al seleccionar una tab.
  final ValueChanged<int>? onSectionSelected;

  /// Título del modo configuración.
  final String? title;

  /// Nombre del usuario.
  final String userName;

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isSell = mode == PosShellMode.sell;
    final showTabs = isSell && sections.isNotEmpty;

    return Material(
      color: colors.primary,
      child: SizedBox(
        height: height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (showTabs)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var index = 0; index < sections.length; index++)
                    _PosTopBarTab(
                      label: sections[index],
                      selected: index == selectedIndex,
                      onTap: onSectionSelected == null ? null : () => onSectionSelected!(index),
                    ),
                ],
              ),
            if (!isSell && title != null)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: TmSpacing.xxl),
                  child: Text(title!, style: tm.textTheme.subheadingLG.copyWith(color: colors.onPrimary)),
                ),
              ),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: TmSpacing.md),
                child: TmUserStatusBar(
                  userName: userName,
                  variant: TmUserStatusBarVariant.multiAction,
                  backgroundColor: colors.background,
                  foregroundColor: colors.textPrimary,
                  actions: [
                    _PosShellAction(
                      icon: Icons.point_of_sale_outlined,
                      tooltip: 'Vender',
                      selected: isSell,
                      onTap: isSell ? null : onSellTap,
                    ),
                    _PosShellAction(
                      icon: Icons.settings_outlined,
                      tooltip: 'Configuración',
                      selected: !isSell,
                      onTap: isSell ? onSettingsTap : null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tab de sección del shell de venta.
class _PosTopBarTab extends StatelessWidget {
  const new({required this.label, required this.selected, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final labelColor = selected ? colors.onPrimary : colors.onPrimary.withValues(alpha: 0.7);
    final labelStyle = selected
        ? tm.textTheme.subheadingLG.copyWith(color: labelColor)
        : tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.regular, color: labelColor);

    return InkWell(
      onTap: onTap,
      child: Ink(
        height: PosTopBar.height,
        padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md),
        decoration: BoxDecoration(
          color: selected ? PosTopBar.selectedTabColor : Colors.transparent,
          border: selected ? Border(bottom: BorderSide(color: colors.onPrimary, width: 3)) : null,
        ),
        child: Center(child: Text(label, style: labelStyle)),
      ),
    );
  }
}

/// Acción de cambio de shell dentro de la píldora de usuario.
class _PosShellAction extends StatelessWidget {
  const new({required this.icon, required this.tooltip, required this.selected, this.onTap});

  final IconData icon;
  final String tooltip;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;
    final foreground = selected ? colors.primary : colors.textSecondary;

    return Tooltip(
      message: tooltip,
      child: InkResponse(
        onTap: onTap,
        radius: TmSizes.iconLg,
        customBorder: const CircleBorder(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: TmSizes.iconXl,
          height: TmSizes.iconXl,
          decoration: BoxDecoration(
            color: selected ? colors.primarySubtle : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: TmSizes.iconMd, color: foreground),
        ),
      ),
    );
  }
}
