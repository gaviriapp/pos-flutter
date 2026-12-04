import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Acciones inferiores de configuración fiscal.
class FiscalConfigurationActions extends StatelessWidget {
  /// Crea las acciones.
  const new({required this.onDiscard, required this.onSave, super.key});

  /// Callback para descartar cambios.
  final VoidCallback onDiscard;

  /// Callback para guardar cambios.
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: TmSpacing.md,
      runSpacing: TmSpacing.sm,
      children: [
        TmButton(label: 'Descartar', variant: TmButtonVariant.outlined, onPressed: onDiscard),
        ReactiveFormConsumer(
          builder: (context, form, child) {
            return TmButton(label: 'Guardar cambios', onPressed: form.valid ? onSave : null);
          },
        ),
      ],
    );
  }
}
