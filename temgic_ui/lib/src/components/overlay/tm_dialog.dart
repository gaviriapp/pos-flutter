import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_button.dart';

/// Diálogos de TEMGIC UI.
///
/// ## Ejemplos:
/// ```dart
/// await TmDialog.show(
///   context,
///   title: 'Detalle del pedido',
///   content: Text('...'),
///   actions: [TmButton(label: 'Cerrar', onPressed: () => Navigator.pop(context))],
/// );
///
/// final confirmed = await TmDialog.confirm(
///   context,
///   title: 'Eliminar tienda',
///   message: 'Esta acción no se puede deshacer.',
///   confirmLabel: 'Eliminar',
///   danger: true,
/// );
/// ```
abstract final class TmDialog {
  /// Muestra un diálogo estilizado con el tema activo.
  static Future<T?> show<T>(
    BuildContext context, {
    String? title,
    Widget? content,
    List<Widget> actions = const [],
    bool barrierDismissible = true,
  }) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TmRadius.lg)),
          elevation: 0,
          insetPadding: const EdgeInsets.all(TmSpacing.lg),
          titlePadding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.xs),
          contentPadding: const EdgeInsets.fromLTRB(TmSpacing.lg, 0, TmSpacing.lg, TmSpacing.md),
          actionsPadding: const EdgeInsets.fromLTRB(TmSpacing.lg, 0, TmSpacing.lg, TmSpacing.md),
          title: title == null
              ? null
              : Text(title, style: tm.textTheme.subheadingSM.copyWith(color: colors.textPrimary)),
          content: content,
          actions: actions,
        );
      },
    );
  }

  /// Muestra contenido arbitrario en un [Dialog] sin `IntrinsicWidth`.
  ///
  /// Úsalo cuando el contenido tenga scrollables o layouts que no soportan
  /// medidas intrínsecas (a diferencia de `AlertDialog`).
  static Future<T?> showContent<T>(
    BuildContext context, {
    required Widget content,
    double? maxWidth = 480,
    EdgeInsets insetPadding = const EdgeInsets.all(TmSpacing.lg),
    bool barrierDismissible = true,
  }) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => Dialog(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        insetPadding: insetPadding,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TmRadius.lg)),
        child: maxWidth == null
            ? content
            : ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: content,
              ),
      ),
    );
  }

  /// Diálogo de confirmación. Devuelve `true` si el usuario confirma.
  static Future<bool> confirm(
    BuildContext context, {
    required String title,
    String? message,
    String confirmLabel = 'Confirmar',
    String cancelLabel = 'Cancelar',
    bool danger = false,
    bool barrierDismissible = true,
  }) async {
    final tm = TmTheme.of(context);

    final result = await show<bool>(
      context,
      title: title,
      barrierDismissible: barrierDismissible,
      content: message == null
          ? null
          : Text(message, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary)),
      actions: [
        TmButton(
          label: cancelLabel,
          variant: TmButtonVariant.outlined,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(false),
        ),
        TmButton(
          label: confirmLabel,
          variant: danger ? TmButtonVariant.danger : TmButtonVariant.primary,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );

    return result ?? false;
  }
}
