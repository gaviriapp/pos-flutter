import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'models/tm_select_item.dart';
import 'tm_checkbox.dart';

/// Selección múltiple de TEMGIC UI (grupo de checkboxes).
///
/// El valor es una `List<int>` con los ids seleccionados. Soporta modo plano
/// ([value]/[onChanged]) y reactive ([formControl] o [formControlName] con
/// `FormControl<List<int>>`).
///
/// ## Ejemplo:
/// ```dart
/// TmMultiSelect(
///   labelText: 'Categorías',
///   options: const [
///     TmSelectItem(id: 1, name: 'Comida'),
///     TmSelectItem(id: 2, name: 'Bebidas'),
///   ],
///   value: const [1],
///   onChanged: (ids) {},
/// )
/// ```
class TmMultiSelect extends StatelessWidget {
  /// Opciones seleccionables
  final List<TmSelectItem> options;

  /// Ids seleccionados (modo plano)
  final List<int> value;

  /// Callback de cambio (modo plano)
  final ValueChanged<List<int>>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<List<int>>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Label que aparece arriba del grupo
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si el grupo está habilitado (modo plano)
  final bool enabled;

  /// Orientación del grupo
  final Axis orientation;

  /// Espacio entre opciones
  final double spacing;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmMultiSelect({
    super.key,
    required this.options,
    this.value = const [],
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.orientation = Axis.vertical,
    this.spacing = TmSpacing.sm,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<List<int>>(
      value: value,
      onChanged: onChanged == null ? null : (ids) => onChanged!(ids ?? []),
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final current = state.value ?? const [];

        final checkboxes = options.map((option) {
          final isSelected = current.contains(option.id);
          final optionEnabled = state.enabled && option.enabled;

          return TmCheckbox(
            label: option.name,
            value: isSelected,
            enabled: optionEnabled,
            onChanged: state.onChanged == null || !optionEnabled
                ? null
                : (_) => state.onChanged!(_toggle(current, option.id)),
          );
        }).toList();

        final Widget group;
        if (orientation == Axis.horizontal) {
          group = Wrap(
            spacing: spacing,
            runSpacing: spacing,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: checkboxes,
          );
        } else {
          group = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < checkboxes.length; i++) ...[if (i > 0) SizedBox(height: spacing), checkboxes[i]],
            ],
          );
        }

        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: group,
        );
      },
    );
  }

  List<int> _toggle(List<int> current, int optionId) {
    final next = List<int>.of(current);
    if (next.contains(optionId)) {
      next.remove(optionId);
    } else {
      next.add(optionId);
    }
    return next;
  }
}
