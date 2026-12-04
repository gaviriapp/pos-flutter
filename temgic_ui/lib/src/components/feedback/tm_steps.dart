import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';

/// Paso de [TmSteps].
@immutable
class TmStep {
  const TmStep({required this.label});

  /// Etiqueta del paso
  final String label;
}

/// Indicador de pasos de un proceso de TEMGIC UI.
///
/// Muestra el progreso de un flujo (ej. registro): círculos con número,
/// check en los completados y conectores.
///
/// ## Ejemplo:
/// ```dart
/// TmSteps(
///   currentStep: 0,
///   showStepCount: true,
///   steps: const [
///     TmStep(label: 'Datos'),
///     TmStep(label: 'Pago'),
///     TmStep(label: 'Confirmación'),
///   ],
/// )
/// ```
class TmSteps extends StatelessWidget {
  /// Paso actual (0-based)
  final int currentStep;

  /// Pasos del proceso
  final List<TmStep> steps;

  /// Orientación
  final Axis orientation;

  /// Si muestra el texto "Paso X de N"
  final bool showStepCount;

  const TmSteps({
    super.key,
    required this.currentStep,
    required this.steps,
    this.orientation = Axis.horizontal,
    this.showStepCount = false,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showStepCount)
          Padding(
            padding: const EdgeInsets.only(bottom: TmSpacing.sm),
            child: Text(
              'Paso ${currentStep + 1} de ${steps.length}',
              style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.textSecondary),
            ),
          ),
        if (orientation == Axis.horizontal) _buildHorizontal(context) else _buildVertical(context),
      ],
    );
  }

  Widget _buildHorizontal(BuildContext context) {
    final tm = TmTheme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < steps.length; i++)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    _buildCircle(context, i),
                    if (i < steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.symmetric(horizontal: TmSpacing.xxs),
                          color: i < currentStep ? tm.colors.primary : tm.colors.border,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: TmSpacing.xs),
                Padding(
                  padding: const EdgeInsets.only(right: TmSpacing.xs),
                  child: Text(
                    steps[i].label,
                    style: tm.textTheme.bodySM.copyWith(
                      color: i <= currentStep ? tm.colors.textPrimary : tm.colors.textTertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildVertical(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < steps.length; i++)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  _buildCircle(context, i),
                  if (i < steps.length - 1)
                    Container(width: 2, height: 24, color: i < currentStep ? tm.colors.primary : tm.colors.border),
                ],
              ),
              const SizedBox(width: TmSpacing.sm),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: TmSpacing.sm),
                  child: Text(
                    steps[i].label,
                    style: tm.textTheme.bodySM.copyWith(
                      color: i <= currentStep ? tm.colors.textPrimary : tm.colors.textTertiary,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildCircle(BuildContext context, int index) {
    final colors = TmTheme.of(context).colors;
    final isCompleted = index < currentStep;
    final isCurrent = index == currentStep;
    final isActive = isCompleted || isCurrent;

    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? colors.primary : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(color: isActive ? colors.primary : colors.border, width: 2),
      ),
      child: isCompleted
          ? Icon(Icons.check, size: 16, color: colors.onPrimary)
          : Text(
              '${index + 1}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isActive ? colors.onPrimary : colors.textTertiary,
              ),
            ),
    );
  }
}
