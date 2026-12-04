import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Layout base de las páginas del shell de configuración.
///
/// Debe usarse dentro de un contenedor con altura acotada (el shell de
/// configuración lo garantiza).
class SettingsPageLayout extends StatelessWidget {
  /// Crea el layout.
  const new({
    required this.title,
    required this.description,
    this.supportingText,
    this.icon,
    this.leading,
    this.trailing,
    this.child,
    super.key,
  });

  /// Título de la página.
  final String title;

  /// Descripción corta.
  final String description;

  /// Texto auxiliar opcional debajo de la descripción.
  final String? supportingText;

  /// Icono para el estado vacío.
  final IconData? icon;

  /// Widget opcional arriba del header (ej. volver).
  final Widget? leading;

  /// Acción opcional alineada a la derecha del header.
  final Widget? trailing;

  /// Contenido real. Si es null se muestra un estado "en construcción".
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Padding(
      padding: const EdgeInsets.all(TmSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (leading != null) ...[
            Align(alignment: Alignment.centerLeft, child: leading),
            const SizedBox(height: TmSpacing.sm),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: tm.textTheme.headingLG.copyWith(color: tm.colors.textPrimary)),
                    const SizedBox(height: TmSpacing.xxs),
                    Text(description, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary)),
                    if (supportingText != null) ...[
                      const SizedBox(height: TmSpacing.xxs),
                      Text(supportingText!, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textTertiary)),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: TmSpacing.md), trailing!],
            ],
          ),
          const SizedBox(height: TmSpacing.lg),
          Expanded(
            child:
                child ??
                TmEmptyState(
                  icon: icon,
                  title: 'En construcción',
                  description: 'La sección "$title" estará disponible próximamente.',
                ),
          ),
        ],
      ),
    );
  }
}
