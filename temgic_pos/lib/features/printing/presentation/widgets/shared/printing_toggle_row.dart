import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Fila de configuración con switch.
class PrintingToggleRow extends StatelessWidget {
  /// Crea la fila.
  const new({required this.label, required this.controlName, this.description, super.key});

  /// Texto principal.
  final String label;

  /// Descripción opcional.
  final String? description;

  /// Nombre del control del formulario.
  final String controlName;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: tm.textTheme.bodyRegular.copyWith(color: colors.textPrimary)),
              if (description != null) ...[
                const SizedBox(height: 2),
                Text(description!, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
              ],
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        TmSwitch(formControlName: controlName),
      ],
    );
  }
}
