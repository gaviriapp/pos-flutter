import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import '../inputs/tm_search_input.dart';
import '../overlay/tm_bottom_sheet.dart';
import '../selection/models/tm_select_item.dart';
import '../selection/tm_picker_shell.dart';

/// Select con búsqueda de TEMGIC UI (form-capable).
///
/// Como `TmPickerField` pero el bottom sheet incluye un buscador que filtra
/// las opciones por nombre. Soporta modo plano ([value]/[onChanged]) y reactive
/// ([formControl] o [formControlName]).
///
/// ## Ejemplo:
/// ```dart
/// TmSearchSelect(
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
class TmSearchSelect extends StatelessWidget {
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

  /// Placeholder del buscador dentro del sheet
  final String searchHint;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmSearchSelect({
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
    this.searchHint = 'Buscar...',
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
    final result = await TmBottomSheet.show<int>(
      context,
      title: sheetTitle ?? labelText,
      child: _TmSearchSelectSheet(items: items, selected: state.value, searchHint: searchHint),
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

class _TmSearchSelectSheet extends StatefulWidget {
  const _TmSearchSelectSheet({required this.items, required this.selected, required this.searchHint});

  final List<TmSelectItem> items;
  final int? selected;
  final String searchHint;

  @override
  State<_TmSearchSelectSheet> createState() => _TmSearchSelectSheetState();
}

class _TmSearchSelectSheetState extends State<_TmSearchSelectSheet> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<TmSelectItem> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) {
      return widget.items;
    }
    return widget.items.where((option) => option.name.toLowerCase().contains(query)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final filtered = _filtered;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(TmSpacing.lg, 0, TmSpacing.lg, TmSpacing.sm),
          child: TmSearchInput(
            controller: _controller,
            hintText: widget.searchHint,
            autofocus: true,
            onChanged: (value) => setState(() => _query = value),
            onClear: () => setState(() => _query = ''),
          ),
        ),
        Flexible(
          child: filtered.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(TmSpacing.lg),
                  child: Text('Sin resultados', style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary)),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(vertical: TmSpacing.xs),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final option = filtered[index];
                    final isSelected = option.id == widget.selected;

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
        ),
      ],
    );
  }
}
