import 'package:flutter/material.dart';

import '../../foundations/tm_spacing.dart';
import '../inputs/tm_input_decoration.dart';

/// Layout compartido de campos de TEMGIC UI.
///
/// Renderiza el label arriba, el [child] y el texto de ayuda o error abajo,
/// con los mismos estilos que los inputs (`TmInputDecoration`).
///
/// Es interno del paquete: lo comparten los componentes de selection.
class TmFieldLayout extends StatelessWidget {
  const TmFieldLayout({
    super.key,
    required this.child,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
  });

  /// Contenido del campo
  final Widget child;

  /// Label que aparece arriba del campo
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda (se oculta si hay error)
  final String? helperText;

  /// Texto de error
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final support = errorText != null
        ? Text(errorText!, style: TmInputDecoration.errorStyle(context))
        : helperText != null
        ? Text(helperText!, style: TmInputDecoration.helperStyle(context))
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (labelText != null) ...[
          Text(labelText!, style: labelStyle ?? TmInputDecoration.labelStyle(context)),
          const SizedBox(height: TmInputDecoration.labelGap),
        ],
        child,
        if (support != null) ...[const SizedBox(height: TmSpacing.xxs), support],
      ],
    );
  }
}
