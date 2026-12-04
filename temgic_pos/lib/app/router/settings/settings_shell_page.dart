import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/app/di/di.dart';
import 'package:temgic_pos/app/router/settings/settings_navigation.dart';
import 'package:temgic_pos/app/router/settings/settings_sidebar.dart';
import 'package:temgic_pos/app/router/widgets/pos_shell_frame.dart';
import 'package:temgic_pos/app/router/widgets/pos_top_bar.dart';
import 'package:temgic_pos/features/tables/presentation/pages/tables_page.dart';

/// Shell del modo configuración.
///
/// Mantiene la barra superior (sin tabs ni logo) y muestra la sidebar de
/// secciones dentro de la card de contenido.
class SettingsShellPage extends StatelessWidget {
  /// Crea el shell.
  const new({required this.navigationShell, super.key});

  /// Navigation shell gestionado por GoRouter.
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final activeDestination = settingsDestinations[navigationShell.currentIndex];

    return PosShellFrame(
      appBar: PosTopBar(
        mode: PosShellMode.settings,
        title: 'Configuración',
        // TODO(venta-en-curso): restaurar/recargar la venta antes de volver a vender.
        onSellTap: () => context.goNamed(TablesPage.routeName),
        onSettingsTap: () {},
      ),
      cardPadding: EdgeInsets.zero,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSidebar(
            activeItemId: activeDestination.id,
            onSelectItem: (itemId) {
              final index = settingsDestinations.indexWhere((destination) => destination.id == itemId);
              if (index < 0 || index == navigationShell.currentIndex) {
                return;
              }
              final destination = settingsDestinations[index];
              appLogger.info('[nav] Configuración -> ${destination.label} (${destination.routeName})');
              navigationShell.goBranch(index);
            },
          ),
          Expanded(child: navigationShell),
        ],
      ),
    );
  }
}
