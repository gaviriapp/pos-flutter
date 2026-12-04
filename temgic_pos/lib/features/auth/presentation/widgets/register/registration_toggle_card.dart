import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card con título, descripción y un switch del paso 2.
class RegistrationToggleCard extends StatelessWidget {
  /// Crea la card.
  const new({required this.title, required this.description, required this.formControlName, super.key});

  /// Título de la card.
  final String title;

  /// Descripción de la card.
  final String description;

  /// Nombre del control dentro del formulario.
  final String formControlName;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      padding: const EdgeInsets.all(TmSpacing.md),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(TmRadius.md),
        border: Border.all(color: colors.borderSubtle),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
                ),
                const SizedBox(height: TmSpacing.xxs),
                Text(description, style: tm.textTheme.labelRegular.copyWith(color: colors.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.sm),
          TmSwitch(formControlName: formControlName),
        ],
      ),
    );
  }
}
