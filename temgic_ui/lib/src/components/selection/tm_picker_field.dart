import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';
import '../overlay/tm_bottom_sheet.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'models/tm_select_item.dart';
import 'tm_picker_shell.dart';

/// Campo selector de TEMGIC UI que abre un bottom sheet con la lista de
/// opciones (ideal para móvil y flujos de registro).
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName]).
///
/// ## Ejemplo:
/// ```dart
/// TmPickerField(
///   labelText: 'Ciudad',
///   items: const [
///     TmSelectItem(id: 1, name: 'Medellín'),
///     TmSelectItem(id: 2, name: 'Bogotá'),
///   ],
///   value: 1,
///   onChanged: (id) {},
/// )
/// ```
class TmPickerField extends StatelessWidget {
  /// Opciones seleccionables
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

  /// Si muestra la acción para limpiar el valor
  final bool clearable;

  /// Título del bottom sheet (por defecto usa [labelText])
  final String? sheetTitle;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmPickerField({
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
    this.clearable = false,
    this.sheetTitle,
    this.validationMessages,
    this.showErrors = true,
  });

  String? _labelFor(int? current) {
    if (current == null) {
      return null;
    }
    for (final item in items) {
      if (item.id == current) {
        return item.name;
      }
    }
    return null;
  }

  Future<void> _openSheet(BuildContext context, TmFieldState<int> state) async {
    final tm = TmTheme.of(context);

    final result = await TmBottomSheet.show<int>(
      context,
      title: sheetTitle ?? labelText,
      child: ListView.builder(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(vertical: TmSpacing.xs),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final option = items[index];
          final isSelected = option.id == state.value;

          return ListTile(
            enabled: option.enabled,
            title: Text(
              option.name,
              style: tm.textTheme.bodyRegular.copyWith(
                color: option.enabled ? tm.colors.textPrimary : tm.colors.textDisabled,
              ),
            ),
            trailing: isSelected ? Icon(Icons.check, color: tm.colors.primary) : null,
            onTap: option.enabled ? () => Navigator.of(context).pop(option.id) : null,
          );
        },
      ),
    );

    if (result != null) {
      state.onChanged?.call(result);
    }
  }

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
          child: TmPickerShell(
            text: _labelFor(state.value),
            hint: hint ?? labelText,
            icon: Icons.keyboard_arrow_down,
            enabled: state.enabled,
            onTap: () => _openSheet(context, state),
            onClear: clearable ? () => state.onChanged?.call(null) : null,
          ),
        );
      },
    );
  }
}
