import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';

/// Primera subsección temporal de Sanidad.
class HealthOptionOnePage extends StatelessWidget {
  /// Route name for this page.
  static const routeName = 'settingsHealthOptionOne';

  /// Creates the [HealthOptionOnePage].
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsPageLayout(
      title: 'Sanidad 1',
      description: 'Subsección de sanidad pendiente de definir.',
      icon: Icons.health_and_safety_outlined,
    );
  }
}
