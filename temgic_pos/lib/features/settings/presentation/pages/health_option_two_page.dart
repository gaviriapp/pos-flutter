import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';

/// Segunda subsección temporal de Sanidad.
class HealthOptionTwoPage extends StatelessWidget {
  /// Route name for this page.
  static const routeName = 'settingsHealthOptionTwo';

  /// Creates the [HealthOptionTwoPage].
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsPageLayout(
      title: 'Sanidad 2',
      description: 'Subsección de sanidad pendiente de definir.',
      icon: Icons.health_and_safety_outlined,
    );
  }
}
