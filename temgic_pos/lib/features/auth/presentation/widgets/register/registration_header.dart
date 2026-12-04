import 'package:flutter/material.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/register/registration_step_dots.dart';
import 'package:temgic_pos/features/auth/presentation/widgets/shared/auth_brand.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Header del registro con marca, título e indicador de pasos.
class RegistrationHeader extends StatelessWidget {
  /// Crea el header.
  const new({required this.currentStep, super.key});

  /// Paso actual, empezando en 1.
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return SizedBox(
      height: 108,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Row(
              children: [
                const AuthBrand(),
                const SizedBox(width: TmSpacing.md),
                Container(width: 1, height: 42, color: colors.primary.withValues(alpha: 0.2)),
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Configuración inicial',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                'Completa estos pasos para poner en marcha tu restaurante.',
                textAlign: TextAlign.center,
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
              const SizedBox(height: TmSpacing.sm),
              RegistrationStepDots(currentStep: currentStep),
            ],
          ),
        ],
      ),
    );
  }
}
