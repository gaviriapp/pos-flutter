import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';

/// Variantes de [TmBanner].
enum TmBannerVariant { info, success, warning, error }

/// Estilos visuales de [TmBanner].
enum TmBannerStyle {
  /// Banner plano de ancho completo con barra lateral.
  flat,

  /// Tarjeta redondeada con borde del color de la variante.
  contained,
}

/// Banner full-width de TEMGIC UI (arriba de una sección o pantalla).
///
/// Usa [TmBannerStyle.contained] para una tarjeta redondeada y [action] para
/// una acción personalizada (por ejemplo, un `TmButton` outlined).
///
/// ## Ejemplo:
/// ```dart
/// TmBanner(
///   message: 'Tu sesión expira en 5 minutos',
///   variant: TmBannerVariant.warning,
///   actionLabel: 'Renovar',
///   onAction: () {},
///   onDismiss: () {},
/// )
/// ```
class TmBanner extends StatelessWidget {
  /// Mensaje del banner
  final String message;

  /// Título opcional
  final String? title;

  /// Variante de color
  final TmBannerVariant variant;

  /// Estilo visual
  final TmBannerStyle style;

  /// Ícono opcional (por defecto según la variante)
  final IconData? icon;

  /// Texto de la acción
  final String? actionLabel;

  /// Callback de la acción
  final VoidCallback? onAction;

  /// Acción personalizada. Si se define, reemplaza a [actionLabel]/[onAction].
  final Widget? action;

  /// Callback de cierre (muestra la X)
  final VoidCallback? onDismiss;

  const TmBanner({
    super.key,
    required this.message,
    this.title,
    this.variant = TmBannerVariant.info,
    this.style = TmBannerStyle.flat,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.action,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final Color background;
    final Color accent;
    switch (variant) {
      case TmBannerVariant.info:
        background = colors.primarySubtle;
        accent = colors.primary;
      case TmBannerVariant.success:
        background = colors.successSubtle;
        accent = colors.success;
      case TmBannerVariant.warning:
        background = colors.warningSubtle;
        accent = colors.warning;
      case TmBannerVariant.error:
        background = colors.errorSubtle;
        accent = colors.error;
    }

    final effectiveIcon = icon ?? _defaultIcon(variant);
    final isContained = style == TmBannerStyle.contained;

    return Container(
      width: double.infinity,
      padding: isContained
          ? const EdgeInsets.all(TmSpacing.md)
          : const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.sm, TmSpacing.xs, TmSpacing.sm),
      decoration: BoxDecoration(
        color: background,
        borderRadius: isContained ? BorderRadius.circular(TmRadius.md) : null,
        border: isContained
            ? Border.all(color: accent.withValues(alpha: 0.35))
            : Border(left: BorderSide(color: accent, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: isContained ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: isContained ? 0 : 2),
            child: Icon(effectiveIcon, size: isContained ? TmSizes.iconLg : TmSizes.iconMd, color: accent),
          ),
          const SizedBox(width: TmSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null) ...[
                  Text(title!, style: tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary)),
                  const SizedBox(height: 2),
                ],
                Text(message, style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary)),
              ],
            ),
          ),
          if (action != null)
            Padding(
              padding: const EdgeInsets.only(left: TmSpacing.sm),
              child: action!,
            )
          else if (actionLabel != null && onAction != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: accent,
                padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs),
                minimumSize: const Size(0, 32),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(actionLabel!, style: tm.textTheme.bodySMMedium),
            ),
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: Icon(Icons.close, size: TmSizes.iconMd, color: colors.iconSecondary),
              tooltip: 'Cerrar',
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),
        ],
      ),
    );
  }

  IconData _defaultIcon(TmBannerVariant variant) {
    return switch (variant) {
      TmBannerVariant.info => Icons.info_outline,
      TmBannerVariant.success => Icons.check_circle_outline,
      TmBannerVariant.warning => Icons.warning_amber_outlined,
      TmBannerVariant.error => Icons.error_outline,
    };
  }
}
