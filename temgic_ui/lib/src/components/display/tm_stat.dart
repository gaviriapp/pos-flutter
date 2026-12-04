import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';

/// Tendencia de [TmStat].
enum TmStatTrend { up, down, neutral }

/// Métrica de TEMGIC UI (dashboards/POS).
///
/// ## Ejemplo:
/// ```dart
/// TmStat(
///   label: 'Ventas hoy',
///   value: '\$1.2M',
///   delta: '+12%',
///   trend: TmStatTrend.up,
///   helperText: 'vs ayer',
/// )
/// ```
class TmStat extends StatelessWidget {
  /// Etiqueta de la métrica
  final String label;

  /// Valor principal
  final String value;

  /// Variación opcional (ej. `+12%`)
  final String? delta;

  /// Tendencia de la variación
  final TmStatTrend? trend;

  /// Texto de apoyo debajo del valor
  final String? helperText;

  /// Ícono opcional junto al label
  final IconData? icon;

  const TmStat({
    super.key,
    required this.label,
    required this.value,
    this.delta,
    this.trend,
    this.helperText,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final trendColor = switch (trend) {
      TmStatTrend.up => colors.success,
      TmStatTrend.down => colors.error,
      TmStatTrend.neutral => colors.textTertiary,
      null => colors.textSecondary,
    };

    final trendIcon = switch (trend) {
      TmStatTrend.up => Icons.trending_up,
      TmStatTrend.down => Icons.trending_down,
      TmStatTrend.neutral => Icons.trending_flat,
      null => null,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: colors.primarySubtle, shape: BoxShape.circle),
                child: Icon(icon, size: 18, color: colors.primary),
              ),
              const SizedBox(width: TmSpacing.xs),
            ],
            Flexible(
              child: Text(label, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
            ),
          ],
        ),
        const SizedBox(height: TmSpacing.xs),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Text(value, style: tm.textTheme.headingLG.copyWith(color: colors.textPrimary)),
            ),
            if (delta != null) ...[
              const SizedBox(width: TmSpacing.xs),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (trendIcon != null) ...[Icon(trendIcon, size: 16, color: trendColor), const SizedBox(width: 2)],
                  Text(delta!, style: tm.textTheme.bodySM.copyWith(color: trendColor)),
                ],
              ),
            ],
          ],
        ),
        if (helperText != null)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(helperText!, style: tm.textTheme.labelRegular.copyWith(color: colors.textTertiary)),
          ),
      ],
    );
  }
}
