import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/app/di/di.dart';
import 'package:temgic_pos/app/router/settings/settings_navigation.dart';
import 'package:temgic_pos/app/router/widgets/pos_shell_frame.dart';
import 'package:temgic_pos/app/router/widgets/pos_top_bar.dart';
import 'package:temgic_pos/shared/layout/pos_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Main shell with a fixed custom top bar and the POS section tabs.
///
/// The top bar and the company logo stay visible across every branch; only the
/// body changes with [navigationShell]. The logo sits half over the top bar and
/// half over the content card, so the whole [Scaffold] is wrapped in a [Stack]
/// (the Scaffold paints its body below the bar).
class ShellPage extends StatelessWidget {
  /// Creates the [ShellPage].
  const new({required this.navigationShell, super.key});

  /// Navigation shell managed by GoRouter.
  final StatefulNavigationShell navigationShell;

  static const List<String> _sections = ['Mesas', 'Vender', 'Turno'];

  void _onSelected(int index) {
    appLogger.info('[nav] Sección POS -> ${_sections[index]}');
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return PosShellFrame(
      appBar: PosTopBar(
        mode: PosShellMode.sell,
        sections: _sections,
        selectedIndex: navigationShell.currentIndex,
        onSectionSelected: _onSelected,
        onSellTap: () {},
        // TODO(venta-en-curso): mostrar alerta y persistir antes de cambiar de shell.
        onSettingsTap: () => context.goNamed(settingsEntryDestination.routeName),
      ),
      logo: TmAvatar(
        assetName: 'assets/images/restaurant.webp',
        dimension: posShellAvatarSize,
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
      ),
      child: navigationShell,
    );
  }
}
