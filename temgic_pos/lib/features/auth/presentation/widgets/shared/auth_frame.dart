import 'package:flutter/material.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_background.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Marco visual compartido por login y registro.
class AuthFrame extends StatelessWidget {
  /// Crea el marco.
  const new({required this.child, super.key});

  /// Contenido dentro del área crema.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Scaffold(
      backgroundColor: colors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(TmSpacing.md),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(TmRadius.lg),
            child: SizedBox.expand(
              child: ColoredBox(
                color: AppTheme.pageBackground,
                child: Stack(fit: StackFit.expand, children: [const AuthBackground(), child]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
