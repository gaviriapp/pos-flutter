import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Indicador de pasos del registro.
class RegistrationStepDots extends StatelessWidget {
  /// Crea el indicador.
  const new({required this.currentStep, this.totalSteps = 3, super.key});

  /// Paso actual, empezando en 1.
  final int currentStep;

  /// Total de pasos.
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var step = 1; step <= totalSteps; step++) ...[
          if (step > 1) const SizedBox(width: TmSpacing.xs),
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: step == currentStep ? colors.primary : colors.surfaceDisabled,
            ),
          ),
        ],
      ],
    );
  }
}
