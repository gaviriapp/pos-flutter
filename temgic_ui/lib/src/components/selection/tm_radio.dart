import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'models/tm_select_item.dart';

/// Radio individual de TEMGIC UI (para layouts personalizados).
///
/// Para el caso común usa [TmRadioGroup]. Soporta modo plano
/// ([groupValue]/[onChanged]) y reactive ([formControl] o [formControlName]).
class TmRadio extends StatelessWidget {
  /// Id que representa este radio
  final int value;

  /// Id seleccionado del grupo (modo plano)
  final int? groupValue;

  /// Callback de cambio (modo plano)
  final ValueChanged<int?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<int>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Texto junto al radio
  final String? label;

  /// Si el campo está habilitado (modo plano)
  final bool enabled;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmRadio({
    super.key,
    required this.value,
    this.groupValue,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.label,
    this.enabled = true,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<int>(
      value: groupValue,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final canTap = state.enabled && state.onChanged != null;

        return RadioGroup<int>(
          groupValue: state.value,
          onChanged: state.onChanged ?? (_) {},
          child: _TmRadioRow(
            value: value,
            enabled: state.enabled,
            label: label,
            onLabelTap: canTap ? () => state.onChanged!(value) : null,
          ),
        );
      },
    );
  }
}

/// Grupo de radios de TEMGIC UI.
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName]).
///
/// ## Ejemplo:
/// ```dart
/// TmRadioGroup(
///   labelText: 'Tipo de cliente',
///   options: const [
///     TmSelectItem(id: 1, name: 'Persona natural'),
///     TmSelectItem(id: 2, name: 'Persona jurídica'),
///   ],
///   value: 1,
///   onChanged: (id) {},
/// )
/// ```
class TmRadioGroup extends StatelessWidget {
  /// Opciones del grupo
  final List<TmSelectItem> options;

  /// Id seleccionado (modo plano)
  final int? value;

  /// Callback de cambio (modo plano)
  final ValueChanged<int?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<int>? formControl;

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

  const TmRadioGroup({
    super.key,
    required this.options,
    this.value,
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
    return TmFieldBinding<int>(
      value: value,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final rows = options.map((option) {
          final optionEnabled = state.enabled && option.enabled;
          final optionCanTap = optionEnabled && state.onChanged != null;

          return _TmRadioRow(
            value: option.id,
            enabled: optionEnabled,
            label: option.name,
            onLabelTap: optionCanTap ? () => state.onChanged!(option.id) : null,
          );
        }).toList();

        final Widget group;
        if (orientation == Axis.horizontal) {
          group = Wrap(
            spacing: spacing,
            runSpacing: spacing,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: rows,
          );
        } else {
          group = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < rows.length; i++) ...[if (i > 0) SizedBox(height: spacing), rows[i]],
            ],
          );
        }

        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: RadioGroup<int>(groupValue: state.value, onChanged: state.onChanged ?? (_) {}, child: group),
        );
      },
    );
  }
}

class _TmRadioRow extends StatelessWidget {
  const _TmRadioRow({required this.value, required this.enabled, this.label, this.onLabelTap});

  final int value;
  final bool enabled;
  final String? label;
  final VoidCallback? onLabelTap;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<int>(
          value: value,
          enabled: enabled,
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colors.textDisabled;
            }
            if (states.contains(WidgetState.selected)) {
              return colors.primary;
            }
            return Colors.transparent;
          }),
          side: BorderSide(color: enabled ? colors.border : colors.textDisabled, width: 2),
        ),
        if (label != null) ...[
          const SizedBox(width: TmSpacing.xs),
          Flexible(
            child: GestureDetector(
              onTap: onLabelTap,
              child: Text(
                label!,
                style: tm.textTheme.bodyRegular.copyWith(color: enabled ? colors.textPrimary : colors.textDisabled),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
