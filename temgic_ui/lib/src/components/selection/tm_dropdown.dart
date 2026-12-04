import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import '../inputs/tm_input_decoration.dart';
import 'models/tm_select_item.dart';

/// Dropdown de TEMGIC UI con el mismo look que [TmInput].
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName]).
///
/// ## Ejemplo:
/// ```dart
/// TmDropdown(
///   labelText: 'Ciudad',
///   hint: 'Selecciona una ciudad',
///   items: const [
///     TmSelectItem(id: 1, name: 'Medellín'),
///     TmSelectItem(id: 2, name: 'Bogotá'),
///   ],
///   value: 1,
///   onChanged: (id) {},
/// )
/// ```
class TmDropdown extends StatelessWidget {
  /// Opciones del dropdown
  final List<TmSelectItem> items;

  /// Id seleccionado (modo plano)
  final int? value;

  /// Callback de cambio (modo plano)
  final ValueChanged<int?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<int>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Label que aparece arriba del campo
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto del placeholder
  final String? hint;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si el campo está habilitado (modo plano)
  final bool enabled;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmDropdown({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.labelText,
    this.labelStyle,
    this.hint,
    this.helperText,
    this.errorText,
    this.enabled = true,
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
        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: _buildDropdown(context, state),
        );
      },
    );
  }

  Widget _buildDropdown(BuildContext context, TmFieldState<int> state) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final hasValue = state.value != null && items.any((item) => item.id == state.value);
    final effectiveValue = hasValue ? state.value : null;
    final hintText = hint;

    return InputDecorator(
      decoration: TmInputDecoration.build(context, enabled: state.enabled).copyWith(contentPadding: EdgeInsets.zero),
      isEmpty: !hasValue,
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: effectiveValue,
          hint: hintText == null || hintText.isEmpty
              ? null
              : Text(hintText, overflow: TextOverflow.ellipsis, style: TmInputDecoration.hintStyle(context)),
          isExpanded: true,
          isDense: true,
          padding: TmInputDecoration.contentPadding.copyWith(right: 0),
          items: items.map((option) {
            return DropdownMenuItem<int>(
              value: option.id,
              enabled: option.enabled,
              child: Text(
                option.name,
                overflow: TextOverflow.ellipsis,
                style: tm.textTheme.bodyRegular.copyWith(
                  color: option.enabled ? colors.textPrimary : colors.textDisabled,
                ),
              ),
            );
          }).toList(),
          onChanged: state.onChanged == null ? null : (newValue) => state.onChanged!(newValue),
          icon: SizedBox(
            width: TmSpacing.xxl,
            child: Icon(Icons.keyboard_arrow_down, color: state.enabled ? colors.iconSecondary : colors.textDisabled),
          ),
          style: tm.textTheme.bodyRegular.copyWith(color: colors.textPrimary),
          dropdownColor: colors.surface,
          borderRadius: BorderRadius.circular(TmRadius.sm),
        ),
      ),
    );
  }
}
