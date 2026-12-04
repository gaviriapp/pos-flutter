import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/tm_button.dart';
import 'tm_state_view.dart';

/// Estado de error de TEMGIC UI (fallo al cargar datos).
///
/// ## Ejemplo:
/// ```dart
/// TmErrorState(
///   title: 'No pudimos cargar los datos',
///   description: 'Revisa tu conexión e intenta de nuevo.',
///   onRetry: () {},
/// )
/// ```
class TmErrorState extends StatelessWidget {
  /// Ícono principal (por defecto `error_outline`)
  final IconData? icon;

  /// Título
  final String title;

  /// Descripción opcional
  final String? description;

  /// Callback del botón de reintento
  final VoidCallback? onRetry;

  /// Texto del botón de reintento
  final String retryLabel;

  /// Acción custom (tiene prioridad sobre [onRetry])
  final Widget? action;

  /// Padding del bloque
  final EdgeInsetsGeometry padding;

  const TmErrorState({
    super.key,
    required this.title,
    this.icon,
    this.description,
    this.onRetry,
    this.retryLabel = 'Reintentar',
    this.action,
    this.padding = const EdgeInsets.all(TmSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    final effectiveAction = action ?? (onRetry == null ? null : TmButton(label: retryLabel, onPressed: onRetry));

    return TmStateView(
      icon: icon ?? Icons.error_outline,
      iconBackgroundColor: colors.errorSubtle,
      iconColor: colors.error,
      title: title,
      description: description,
      action: effectiveAction,
      padding: padding,
    );
  }
}
