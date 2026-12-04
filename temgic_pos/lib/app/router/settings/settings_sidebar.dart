import 'package:flutter/material.dart';
import 'package:temgic_pos/app/router/settings/settings_navigation.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Sidebar del shell de configuración.
class SettingsSidebar extends StatefulWidget {
  /// Crea el sidebar.
  const new({required this.activeItemId, required this.onSelectItem, super.key});

  /// Id del ítem activo.
  final String activeItemId;

  /// Callback al seleccionar un ítem.
  final ValueChanged<String> onSelectItem;

  @override
  State<SettingsSidebar> createState() => _SettingsSidebarState();
}

class _SettingsSidebarState extends State<SettingsSidebar> {
  final Set<String> _openSections = {};

  @override
  void initState() {
    super.initState();
    _ensureActiveSectionOpen();
  }

  @override
  void didUpdateWidget(covariant SettingsSidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeItemId != widget.activeItemId) {
      _ensureActiveSectionOpen(notify: true);
    }
  }

  void _ensureActiveSectionOpen({bool notify = false}) {
    final section = settingsSectionForItem(widget.activeItemId);
    final added = _openSections.add(section.id);
    if (notify && added && mounted) {
      setState(() {});
    }
  }

  void _toggleSection(String sectionId) {
    setState(() {
      if (!_openSections.add(sectionId)) {
        _openSections.remove(sectionId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return TmSidebarAccordion(
      width: 340,
      sections: [
        for (final section in settingsSections)
          TmSidebarSection(
            id: section.id,
            title: section.title,
            icon: section.icon,
            isOpen: _openSections.contains(section.id),
            items: [
              for (final destination in settingsDestinations)
                if (destination.sectionId == section.id) TmSidebarItem(id: destination.id, label: destination.label),
            ],
          ),
      ],
      activeItemId: widget.activeItemId,
      onToggleSection: _toggleSection,
      onSelectItem: widget.onSelectItem,
      backgroundColor: tm.colors.background,
      activeItemBackgroundColor: AppTheme.menuCardActive,
    );
  }
}
