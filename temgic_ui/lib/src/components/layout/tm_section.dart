import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';

/// Sección de contenido de TEMGIC UI.
///
/// Agrupa un bloque de contenido con un header estandarizado (título,
/// subtítulo y acción opcional) manteniendo la tipografía y el spacing del
/// design system.
///
/// El espaciado entre secciones lo maneja el padre (por ejemplo un
/// `Column(spacing: TmSpacing.lg)`).
///
/// ## Ejemplo:
/// ```dart
/// TmSection(
///   title: 'Datos personales',
///   subtitle: 'Información básica del usuario',
///   trailing: TextButton(onPressed: () {}, child: const Text('Editar')),
///   child: const PersonalDataForm(),
/// )
/// ```
class TmSection extends StatelessWidget {
  /// Título de la sección
  final String? title;

  /// Subtítulo de la sección
  final String? subtitle;

  /// Acción o widget opcional al final del header
  final Widget? trailing;

  /// Contenido de la sección
  final Widget child;

  /// Espacio entre el header y el contenido. Por defecto [TmSpacing.md] (16).
  final double spacing;

  const TmSection({
    super.key,
    this.title,
    this.subtitle,
    this.trailing,
    required this.child,
    this.spacing = TmSpacing.md,
  });

  bool get _hasHeader => title != null || subtitle != null || trailing != null;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_hasHeader) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (title != null)
                      Text(title!, style: tm.textTheme.subheadingSM.copyWith(color: tm.colors.textPrimary)),
                    if (subtitle != null)
                      Padding(
                        padding: const EdgeInsets.only(top: TmSpacing.xxs),
                        child: Text(subtitle!, style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary)),
                      ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
          SizedBox(height: spacing),
        ],
        child,
      ],
    );
  }
}
