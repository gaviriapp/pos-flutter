import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/pos_ticket_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Acción de un `PosTicketPanel` (label + callback).
class PosTicketAction {
  /// Crea el [PosTicketAction].
  const new({required this.label, this.onPressed});

  /// Texto del botón.
  final String label;

  /// Callback al presionar (null = deshabilitado).
  final VoidCallback? onPressed;
}

/// Panel derecho tipo ticket (cascarón `PosTicketCard`).
///
/// Siempre muestra un [title] centrado (20 bold). El POS arma su propio
/// contenido y opcionalmente muestra hasta dos acciones en fila (primaria a la
/// izquierda y outline a la derecha), separadas por 16.
class PosTicketPanel extends StatelessWidget {
  /// Crea el [PosTicketPanel].
  const new({required this.title, this.belowTitle, this.child, this.primaryAction, this.outlineAction, super.key});

  /// Título del ticket (siempre visible).
  final String title;

  /// Contenido opcional justo debajo del título (ej. un selector).
  final Widget? belowTitle;

  /// Contenido del ticket (opcional).
  final Widget? child;

  /// Acción primaria (arriba).
  final PosTicketAction? primaryAction;

  /// Acción outline (abajo).
  final PosTicketAction? outlineAction;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final primary = primaryAction;
    final outline = outlineAction;
    final hasActions = primary != null || outline != null;

    return PosTicketCard(
      color: colors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: tm.textTheme.subheadingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
          const SizedBox(height: TmSpacing.md),
          if (belowTitle != null) ...[belowTitle!, const SizedBox(height: TmSpacing.md)],
          Expanded(child: child ?? const SizedBox.shrink()),
          if (hasActions) ...[
            const SizedBox(height: TmSpacing.md),
            if (primary != null && outline != null)
              Row(
                children: [
                  Expanded(
                    child: TmButton(label: primary.label, onPressed: primary.onPressed),
                  ),
                  const SizedBox(width: TmSpacing.md),
                  Expanded(
                    child: TmButton(
                      label: outline.label,
                      variant: TmButtonVariant.outlined,
                      onPressed: outline.onPressed,
                    ),
                  ),
                ],
              )
            else
              TmButton(
                label: primary?.label ?? outline!.label,
                variant: primary == null ? TmButtonVariant.outlined : TmButtonVariant.primary,
                onPressed: primary?.onPressed ?? outline!.onPressed,
                width: double.infinity,
              ),
          ],
        ],
      ),
    );
  }
}
