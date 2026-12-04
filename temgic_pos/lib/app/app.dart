import 'package:flutter/material.dart';
import 'package:temgic_pos/app/router/app_router.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';

/// Root widget of the Temgic POS application.
class TemgicPosApp extends StatelessWidget {
  /// Creates the [TemgicPosApp].
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Temgic POS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // darkTheme: AppTheme.dark,
      routerConfig: appRouter,
    );
  }
}
