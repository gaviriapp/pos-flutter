import 'package:flutter/material.dart';

import '../../foundations/colors/tm_color_scheme.dart';
import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';

/// Variantes de color de [TmBadge].
enum TmBadgeVariant { neutral, primary, secondary, success, warning, error }

/// Estilos de [TmBadge].
enum TmBadgeStyle {
  /// Fondo del color de la variante y texto `on*`
  solid,

  /// Fondo sutil de la variante y texto principal
  soft,
}

/// Badge de TEMGIC UI para mostrar estados (compacto).
///
/// Para categorías usa [TmTag].
///
/// ## Ejemplos:
/// ```dart
/// TmBadge(label: 'Activo', variant: TmBadgeVariant.success)
/// TmBadge(label: 'Pendiente', variant: TmBadgeVariant.warning, style: TmBadgeStyle.soft)
/// TmBadge.dot(variant: TmBadgeVariant.error)
/// TmBadge.count(label: '3')
/// ```
class TmBadge extends StatelessWidget {
  /// Texto del badge (null en modo dot)
  final String? label;

  /// Variante de color
  final TmBadgeVariant variant;

  /// Estilo visual
  final TmBadgeStyle style;

  /// Ícono opcional a la izquierda del label
  final IconData? icon;

  /// Si muestra un punto antes del label
  final bool showDot;

  final bool _isCount;

  const TmBadge({
    super.key,
    required this.label,
    this.variant = TmBadgeVariant.neutral,
    this.style = TmBadgeStyle.solid,
    this.icon,
    this.showDot = false,
  }) : _isCount = false;

  /// Badge tipo punto (sin label).
  const TmBadge.dot({super.key, this.variant = TmBadgeVariant.neutral})
    : label = null,
      style = TmBadgeStyle.solid,
      icon = null,
      showDot = false,
      _isCount = false;

  /// Badge circular de contador (ej. notificaciones).
  ///
  /// Un dígito se ve como círculo; con más dígitos crece a píldora.
  const TmBadge.count({
    super.key,
    required this.label,
    this.variant = TmBadgeVariant.error,
    this.style = TmBadgeStyle.solid,
  }) : icon = null,
       showDot = false,
       _isCount = true;

  bool get _isDot => label == null;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    if (_isDot) {
      return Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: variant == TmBadgeVariant.neutral ? colors.iconTertiary : _solidBackground(colors, variant),
          shape: BoxShape.circle,
        ),
      );
    }

    final background = style == TmBadgeStyle.solid
        ? _solidBackground(colors, variant)
        : _softBackground(colors, variant);
    final foreground = style == TmBadgeStyle.solid ? _onColor(colors, variant) : _softForeground(colors, variant);
    final dotColor = style == TmBadgeStyle.solid ? foreground : _solidBackground(colors, variant);

    if (_isCount) {
      final isSingleCharacter = label!.length == 1;

      return Container(
        width: isSingleCharacter ? 20 : null,
        height: 20,
        constraints: isSingleCharacter ? null : const BoxConstraints(minWidth: 20),
        alignment: Alignment.center,
        padding: isSingleCharacter ? null : const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(TmRadius.full)),
        child: Text(label!, style: tm.textTheme.label.copyWith(color: foreground)),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs, vertical: TmSpacing.xxs),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(TmRadius.full)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: TmSizes.iconSm, color: foreground),
            const SizedBox(width: TmSpacing.xxs),
          ],
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Text(label!, style: tm.textTheme.label.copyWith(color: foreground)),
        ],
      ),
    );
  }

  Color _solidBackground(TmColorScheme colors, TmBadgeVariant variant) {
    return switch (variant) {
      TmBadgeVariant.neutral => colors.surfaceDisabled,
      TmBadgeVariant.primary => colors.primary,
      TmBadgeVariant.secondary => colors.secondary,
      TmBadgeVariant.success => colors.success,
      TmBadgeVariant.warning => colors.warning,
      TmBadgeVariant.error => colors.error,
    };
  }

  Color _onColor(TmColorScheme colors, TmBadgeVariant variant) {
    return switch (variant) {
      TmBadgeVariant.neutral => colors.textSecondary,
      TmBadgeVariant.primary => colors.onPrimary,
      TmBadgeVariant.secondary => colors.onSecondary,
      TmBadgeVariant.success => colors.onSuccess,
      TmBadgeVariant.warning => colors.onWarning,
      TmBadgeVariant.error => colors.onError,
    };
  }

  Color _softBackground(TmColorScheme colors, TmBadgeVariant variant) {
    return switch (variant) {
      TmBadgeVariant.neutral => colors.surfaceVariant,
      TmBadgeVariant.primary => colors.primarySubtle,
      TmBadgeVariant.secondary => colors.secondarySubtle,
      TmBadgeVariant.success => colors.successSubtle,
      TmBadgeVariant.warning => colors.warningSubtle,
      TmBadgeVariant.error => colors.errorSubtle,
    };
  }

  Color _softForeground(TmColorScheme colors, TmBadgeVariant variant) {
    return variant == TmBadgeVariant.neutral ? colors.textSecondary : colors.textPrimary;
  }
}
