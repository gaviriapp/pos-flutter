import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';

/// Variantes de color de [TmNote].
enum TmNoteVariant { neutral, info, success, warning, error }

/// Estilos de [TmNote].
enum TmNoteStyle {
  /// Bloque destacado con fondo sutil y borde (nota de la orden)
  boxed,

  /// Fila compacta de ícono + texto, sin fondo (nota dentro de un ítem)
  inline,
}

/// Nota / instrucción especial de TEMGIC UI.
///
/// Bloque destacado reutilizable para notas del pedido y notas por ítem
/// (ej. "sin cebolla"). El contenido puede ser un [message] de solo lectura o
/// un [content] arbitrario (ej. un `TmTextArea` para editar la nota).
///
/// ## Ejemplos:
/// ```dart
/// // Nota de la orden (solo lectura)
/// TmNote(
///   label: 'Chef Note / Special Instructions',
///   message: 'Extra spicy. Serve lime beverage well iced.',
/// )
///
/// // Nota editable
/// TmNote(
///   label: 'Nota',
///   content: TmInput(hintText: 'Agregar nota...'),
/// )
///
/// // Nota por ítem (en línea)
/// TmNote(message: 'Sin cebolla', style: TmNoteStyle.inline)
/// ```
class TmNote extends StatelessWidget {
  /// Título de la nota (se muestra en mayúsculas)
  final String? label;

  /// Texto de solo lectura (se ignora si hay [content])
  final String? message;

  /// Contenido custom (tiene prioridad sobre [message]); permite editables
  final Widget? content;

  /// Ícono a la izquierda (default según [variant])
  final IconData? icon;

  /// Variante de color
  final TmNoteVariant variant;

  /// Estilo visual
  final TmNoteStyle style;

  const TmNote({
    super.key,
    this.label,
    this.message,
    this.content,
    this.icon,
    this.variant = TmNoteVariant.warning,
    this.style = TmNoteStyle.boxed,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final (Color background, Color foreground) = _colors(tm);
    final effectiveIcon = icon ?? _defaultIcon(variant);

    switch (style) {
      case TmNoteStyle.boxed:
        return _buildBoxed(tm, background: background, foreground: foreground, icon: effectiveIcon);
      case TmNoteStyle.inline:
        return _buildInline(tm, foreground: foreground, icon: effectiveIcon);
    }
  }

  Widget _buildBoxed(TmThemeData tm, {required Color background, required Color foreground, required IconData icon}) {
    final colors = tm.colors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(TmSpacing.sm),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(TmRadius.sm),
        border: Border.all(color: foreground.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (label != null)
            Row(
              children: [
                Icon(icon, size: TmSizes.iconSm, color: foreground),
                const SizedBox(width: TmSpacing.xxs),
                Flexible(
                  child: Text(
                    label!.toUpperCase(),
                    style: tm.textTheme.label.copyWith(color: foreground, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            )
          else
            Icon(icon, size: TmSizes.iconSm, color: foreground),
          if (_body != null) ...[
            const SizedBox(height: TmSpacing.xxs),
            DefaultTextStyle.merge(
              style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary, fontStyle: FontStyle.italic),
              child: _body!,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInline(TmThemeData tm, {required Color foreground, required IconData icon}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: TmSizes.iconSm, color: foreground),
        const SizedBox(width: TmSpacing.xxs),
        Flexible(
          child: DefaultTextStyle.merge(
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textPrimary, fontStyle: FontStyle.italic),
            child: _body ?? const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  Widget? get _body => content ?? (message != null ? Text(message!) : null);

  (Color, Color) _colors(TmThemeData tm) {
    final colors = tm.colors;
    return switch (variant) {
      TmNoteVariant.neutral => (colors.surfaceVariant, colors.textSecondary),
      TmNoteVariant.info => (colors.primarySubtle, colors.primary),
      TmNoteVariant.success => (colors.successSubtle, colors.success),
      TmNoteVariant.warning => (colors.warningSubtle, colors.warning),
      TmNoteVariant.error => (colors.errorSubtle, colors.error),
    };
  }

  IconData _defaultIcon(TmNoteVariant variant) {
    return switch (variant) {
      TmNoteVariant.neutral => Icons.sticky_note_2_outlined,
      TmNoteVariant.info => Icons.info_outline,
      TmNoteVariant.success => Icons.check_circle_outline,
      TmNoteVariant.warning => Icons.warning_amber_rounded,
      TmNoteVariant.error => Icons.error_outline,
    };
  }
}
