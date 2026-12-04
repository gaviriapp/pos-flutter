import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

const _cityOptions = [
  TmSelectItem(id: 1, name: 'Medellín'),
  TmSelectItem(id: 2, name: 'Bogotá'),
  TmSelectItem(id: 3, name: 'Cali'),
  TmSelectItem(id: 4, name: 'Barranquilla'),
];

final selectionDirectory = WidgetbookComponent(
  name: 'Selection',
  useCases: [
    WidgetbookUseCase(
      name: 'Checkbox',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Acepto los términos',
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'Texto de soporte',
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Debes aceptar los términos',
              )
            : null;

        return _Preview(
          child: _CheckboxDemo(
            label: label,
            enabled: enabled,
            helperText: helper?.isEmpty ?? true ? null : helper,
            errorText: error,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Switch',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Notificaciones',
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'Recibe alertas de pedidos',
        );

        return _Preview(
          child: _SwitchDemo(
            label: label,
            enabled: enabled,
            helperText: helper?.isEmpty ?? true ? null : helper,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Radio',
      builder: (context) {
        final orientation = context.knobs.object.dropdown(
          label: 'Orientation',
          options: const [Axis.vertical, Axis.horizontal],
          initialOption: Axis.vertical,
          labelBuilder: (axis) =>
              axis == Axis.vertical ? 'Vertical' : 'Horizontal',
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Selecciona un tipo',
              )
            : null;

        return _Preview(
          child: _RadioDemo(
            orientation: orientation,
            enabled: enabled,
            errorText: error,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Dropdown',
      builder: (context) {
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Selecciona una ciudad',
              )
            : null;
        final clearable = context.knobs.boolean(
          label: 'Clearable',
          initialValue: false,
        );

        return _Preview(
          child: _DropdownDemo(
            enabled: enabled,
            errorText: error,
            clearable: clearable,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Segmented',
      builder: (context) {
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final expanded = context.knobs.boolean(
          label: 'Expanded',
          initialValue: true,
        );
        final bordered = context.knobs.boolean(
          label: 'Bordered',
          initialValue: true,
        );
        final title = context.knobs.stringOrNull(
          label: 'Title',
          initialValue: 'Período',
        );
        final backgroundColor = context.knobs.colorOrNull(
          label: 'Barra (background)',
          initialValue: const Color(0xFFEBEBEB),
        );
        final selectedColor = context.knobs.colorOrNull(
          label: 'Seleccionado',
          initialValue: const Color(0xFF80132A),
        );
        final size = context.knobs.object.dropdown(
          label: 'Size',
          options: TmButtonSize.values,
          initialOption: TmButtonSize.medium,
          labelBuilder: _sizeLabel,
        );

        return _Preview(
          child: _SegmentedDemo(
            enabled: enabled,
            expanded: expanded,
            bordered: bordered,
            size: size,
            title: title,
            backgroundColor: backgroundColor,
            selectedColor: selectedColor,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Multi Select',
      builder: (context) {
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final orientation = context.knobs.object.dropdown(
          label: 'Orientation',
          options: const [Axis.vertical, Axis.horizontal],
          initialOption: Axis.vertical,
          labelBuilder: (axis) =>
              axis == Axis.vertical ? 'Vertical' : 'Horizontal',
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Selecciona al menos una categoría',
              )
            : null;

        return _Preview(
          child: _MultiSelectDemo(
            enabled: enabled,
            orientation: orientation,
            errorText: error,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Picker Field',
      builder: (context) {
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final clearable = context.knobs.boolean(
          label: 'Clearable',
          initialValue: true,
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Selecciona una ciudad',
              )
            : null;

        return _Preview(
          child: _PickerFieldDemo(
            enabled: enabled,
            clearable: clearable,
            errorText: error,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Date Picker',
      builder: (context) {
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final clearable = context.knobs.boolean(
          label: 'Clearable',
          initialValue: true,
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'La fecha es requerida',
              )
            : null;

        return _Preview(
          child: _DatePickerDemo(
            enabled: enabled,
            clearable: clearable,
            errorText: error,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Time Picker',
      builder: (context) {
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final clearable = context.knobs.boolean(
          label: 'Clearable',
          initialValue: true,
        );

        return _Preview(
          child: _TimePickerDemo(enabled: enabled, clearable: clearable),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Date Range Picker',
      builder: (context) {
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final clearable = context.knobs.boolean(
          label: 'Clearable',
          initialValue: true,
        );

        return _Preview(
          child: _DateRangePickerDemo(enabled: enabled, clearable: clearable),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Slider',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Descuento (%)',
        );
        final showValue = context.knobs.boolean(
          label: 'Show Value',
          initialValue: true,
        );
        final withDivisions = context.knobs.boolean(
          label: 'Divisions',
          initialValue: true,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'El descuento es requerido',
              )
            : null;

        return _Preview(
          child: _SliderDemo(
            label: label,
            showValue: showValue,
            divisions: withDivisions ? 20 : null,
            enabled: enabled,
            errorText: error,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Range Slider',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Precio',
        );
        final showValue = context.knobs.boolean(
          label: 'Show Value',
          initialValue: true,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );

        return _Preview(
          child: _RangeSliderDemo(
            label: label,
            showValue: showValue,
            enabled: enabled,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Quantity Input',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Cantidad',
        );
        final step = context.knobs.double.slider(
          label: 'Step',
          initialValue: 1,
          min: 1,
          max: 5,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final error = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'La cantidad es requerida',
              )
            : null;

        return _Preview(
          child: _QuantityInputDemo(
            label: label,
            step: step.toInt(),
            enabled: enabled,
            errorText: error,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Quantity Selector',
      builder: (context) {
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmQuantitySelectorVariant.values,
          initialOption: TmQuantitySelectorVariant.outlined,
          labelBuilder: (value) => value.name,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final max = context.knobs.int.slider(
          label: 'Max',
          initialValue: 10,
          min: 1,
          max: 50,
        );

        return _Preview(
          child: _QuantitySelectorDemo(
            variant: variant,
            enabled: enabled,
            max: max,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Reactive Form',
      builder: (context) => const _ReactiveSelectionForm(),
    ),
  ],
);

class _QuantitySelectorDemo extends StatefulWidget {
  const _QuantitySelectorDemo({
    required this.variant,
    required this.enabled,
    required this.max,
  });

  final TmQuantitySelectorVariant variant;
  final bool enabled;
  final int max;

  @override
  State<_QuantitySelectorDemo> createState() => _QuantitySelectorDemoState();
}

class _QuantitySelectorDemoState extends State<_QuantitySelectorDemo> {
  int _value = 1;

  @override
  Widget build(BuildContext context) {
    return TmQuantitySelector(
      value: _value,
      max: widget.max,
      enabled: widget.enabled,
      variant: widget.variant,
      onChanged: (value) => setState(() => _value = value.toInt()),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          child: child,
        ),
      ),
    );
  }
}

String _sizeLabel(TmButtonSize size) {
  return switch (size) {
    TmButtonSize.small => 'Small',
    TmButtonSize.medium => 'Medium',
    TmButtonSize.large => 'Large',
  };
}

// ========== DEMOS ==========

class _CheckboxDemo extends StatefulWidget {
  const _CheckboxDemo({
    required this.label,
    required this.enabled,
    this.helperText,
    this.errorText,
  });

  final String label;
  final bool enabled;
  final String? helperText;
  final String? errorText;

  @override
  State<_CheckboxDemo> createState() => _CheckboxDemoState();
}

class _CheckboxDemoState extends State<_CheckboxDemo> {
  bool _value = false;

  @override
  Widget build(BuildContext context) {
    return TmCheckbox(
      label: widget.label,
      value: _value,
      enabled: widget.enabled,
      helperText: widget.helperText,
      errorText: widget.errorText,
      onChanged: (value) => setState(() => _value = value ?? false),
    );
  }
}

class _SwitchDemo extends StatefulWidget {
  const _SwitchDemo({
    required this.label,
    required this.enabled,
    this.helperText,
  });

  final String label;
  final bool enabled;
  final String? helperText;

  @override
  State<_SwitchDemo> createState() => _SwitchDemoState();
}

class _SwitchDemoState extends State<_SwitchDemo> {
  bool _value = true;

  @override
  Widget build(BuildContext context) {
    return TmSwitch(
      label: widget.label,
      value: _value,
      enabled: widget.enabled,
      helperText: widget.helperText,
      onChanged: (value) => setState(() => _value = value ?? false),
    );
  }
}

class _RadioDemo extends StatefulWidget {
  const _RadioDemo({
    required this.orientation,
    required this.enabled,
    this.errorText,
  });

  final Axis orientation;
  final bool enabled;
  final String? errorText;

  @override
  State<_RadioDemo> createState() => _RadioDemoState();
}

class _RadioDemoState extends State<_RadioDemo> {
  int? _value = 1;

  @override
  Widget build(BuildContext context) {
    return TmRadioGroup(
      labelText: 'Tipo de cliente',
      orientation: widget.orientation,
      enabled: widget.enabled,
      errorText: widget.errorText,
      options: const [
        TmSelectItem(id: 1, name: 'Persona natural'),
        TmSelectItem(id: 2, name: 'Persona jurídica'),
        TmSelectItem(id: 3, name: 'Empresa'),
      ],
      value: _value,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _DropdownDemo extends StatefulWidget {
  const _DropdownDemo({
    required this.enabled,
    required this.clearable,
    this.errorText,
  });

  final bool enabled;
  final bool clearable;
  final String? errorText;

  @override
  State<_DropdownDemo> createState() => _DropdownDemoState();
}

class _DropdownDemoState extends State<_DropdownDemo> {
  int? _value = 1;

  @override
  Widget build(BuildContext context) {
    return TmDropdown(
      labelText: 'Ciudad',
      hint: 'Selecciona una ciudad',
      helperText: 'Ciudad de entrega',
      items: _cityOptions,
      value: _value,
      enabled: widget.enabled,
      errorText: widget.errorText,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _SegmentedDemo extends StatefulWidget {
  const _SegmentedDemo({
    required this.enabled,
    required this.expanded,
    required this.bordered,
    required this.size,
    this.title,
    this.backgroundColor,
    this.selectedColor,
  });

  final bool enabled;
  final bool expanded;
  final bool bordered;
  final TmButtonSize size;
  final String? title;
  final Color? backgroundColor;
  final Color? selectedColor;

  @override
  State<_SegmentedDemo> createState() => _SegmentedDemoState();
}

class _SegmentedDemoState extends State<_SegmentedDemo> {
  int? _value = 2;

  @override
  Widget build(BuildContext context) {
    return TmSegmentedControl(
      labelText: widget.title == null ? 'Periodo' : null,
      title: widget.title,
      items: const [
        TmSelectItem(id: 1, name: 'Día'),
        TmSelectItem(id: 2, name: 'Semana'),
        TmSelectItem(id: 3, name: 'Mes'),
      ],
      value: _value,
      enabled: widget.enabled,
      expanded: widget.expanded,
      bordered: widget.bordered,
      size: widget.size,
      backgroundColor: widget.backgroundColor,
      selectedColor: widget.selectedColor,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _MultiSelectDemo extends StatefulWidget {
  const _MultiSelectDemo({
    required this.enabled,
    required this.orientation,
    this.errorText,
  });

  final bool enabled;
  final Axis orientation;
  final String? errorText;

  @override
  State<_MultiSelectDemo> createState() => _MultiSelectDemoState();
}

class _MultiSelectDemoState extends State<_MultiSelectDemo> {
  List<int> _values = const [1];

  @override
  Widget build(BuildContext context) {
    return TmMultiSelect(
      labelText: 'Categorías',
      orientation: widget.orientation,
      enabled: widget.enabled,
      errorText: widget.errorText,
      options: const [
        TmSelectItem(id: 1, name: 'Comida'),
        TmSelectItem(id: 2, name: 'Bebidas'),
        TmSelectItem(id: 3, name: 'Postres'),
        TmSelectItem(id: 4, name: 'Otros', enabled: false),
      ],
      value: _values,
      onChanged: (values) => setState(() => _values = values),
    );
  }
}

class _PickerFieldDemo extends StatefulWidget {
  const _PickerFieldDemo({
    required this.enabled,
    required this.clearable,
    this.errorText,
  });

  final bool enabled;
  final bool clearable;
  final String? errorText;

  @override
  State<_PickerFieldDemo> createState() => _PickerFieldDemoState();
}

class _PickerFieldDemoState extends State<_PickerFieldDemo> {
  int? _value = 1;

  @override
  Widget build(BuildContext context) {
    return TmPickerField(
      labelText: 'Ciudad',
      hint: 'Selecciona una ciudad',
      items: _cityOptions,
      value: _value,
      enabled: widget.enabled,
      clearable: widget.clearable,
      errorText: widget.errorText,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _DatePickerDemo extends StatefulWidget {
  const _DatePickerDemo({
    required this.enabled,
    required this.clearable,
    this.errorText,
  });

  final bool enabled;
  final bool clearable;
  final String? errorText;

  @override
  State<_DatePickerDemo> createState() => _DatePickerDemoState();
}

class _DatePickerDemoState extends State<_DatePickerDemo> {
  DateTime? _value;

  @override
  Widget build(BuildContext context) {
    return TmDatePicker(
      labelText: 'Fecha de nacimiento',
      hint: 'Selecciona una fecha',
      value: _value,
      enabled: widget.enabled,
      clearable: widget.clearable,
      errorText: widget.errorText,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _TimePickerDemo extends StatefulWidget {
  const _TimePickerDemo({required this.enabled, required this.clearable});

  final bool enabled;
  final bool clearable;

  @override
  State<_TimePickerDemo> createState() => _TimePickerDemoState();
}

class _TimePickerDemoState extends State<_TimePickerDemo> {
  TimeOfDay? _value;

  @override
  Widget build(BuildContext context) {
    return TmTimePicker(
      labelText: 'Hora de entrega',
      hint: 'Selecciona una hora',
      value: _value,
      enabled: widget.enabled,
      clearable: widget.clearable,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _DateRangePickerDemo extends StatefulWidget {
  const _DateRangePickerDemo({required this.enabled, required this.clearable});

  final bool enabled;
  final bool clearable;

  @override
  State<_DateRangePickerDemo> createState() => _DateRangePickerDemoState();
}

class _DateRangePickerDemoState extends State<_DateRangePickerDemo> {
  DateTimeRange? _value;

  @override
  Widget build(BuildContext context) {
    return TmDateRangePicker(
      labelText: 'Periodo',
      hint: 'Selecciona un rango',
      value: _value,
      enabled: widget.enabled,
      clearable: widget.clearable,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

// ========== REACTIVE FORM ==========

class _SliderDemo extends StatefulWidget {
  const _SliderDemo({
    required this.label,
    required this.showValue,
    required this.divisions,
    required this.enabled,
    this.errorText,
  });

  final String label;
  final bool showValue;
  final int? divisions;
  final bool enabled;
  final String? errorText;

  @override
  State<_SliderDemo> createState() => _SliderDemoState();
}

class _SliderDemoState extends State<_SliderDemo> {
  double _value = 30;

  @override
  Widget build(BuildContext context) {
    return TmSlider(
      labelText: widget.label.isEmpty ? null : widget.label,
      value: _value,
      min: 0,
      max: 100,
      divisions: widget.divisions,
      showValue: widget.showValue,
      enabled: widget.enabled,
      errorText: widget.errorText,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _RangeSliderDemo extends StatefulWidget {
  const _RangeSliderDemo({
    required this.label,
    required this.showValue,
    required this.enabled,
  });

  final String label;
  final bool showValue;
  final bool enabled;

  @override
  State<_RangeSliderDemo> createState() => _RangeSliderDemoState();
}

class _RangeSliderDemoState extends State<_RangeSliderDemo> {
  RangeValues _values = const RangeValues(20, 60);

  @override
  Widget build(BuildContext context) {
    return TmRangeSlider(
      labelText: widget.label.isEmpty ? null : widget.label,
      value: _values,
      min: 0,
      max: 100,
      showValue: widget.showValue,
      enabled: widget.enabled,
      onChanged: (values) => setState(() => _values = values),
    );
  }
}

class _QuantityInputDemo extends StatefulWidget {
  const _QuantityInputDemo({
    required this.label,
    required this.step,
    required this.enabled,
    this.errorText,
  });

  final String label;
  final int step;
  final bool enabled;
  final String? errorText;

  @override
  State<_QuantityInputDemo> createState() => _QuantityInputDemoState();
}

class _QuantityInputDemoState extends State<_QuantityInputDemo> {
  num _value = 1;

  @override
  Widget build(BuildContext context) {
    return TmQuantityInput(
      labelText: widget.label.isEmpty ? null : widget.label,
      value: _value,
      min: 0,
      max: 10,
      step: widget.step,
      enabled: widget.enabled,
      errorText: widget.errorText,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

class _ReactiveSelectionForm extends StatefulWidget {
  const _ReactiveSelectionForm();

  @override
  State<_ReactiveSelectionForm> createState() => _ReactiveSelectionFormState();
}

class _ReactiveSelectionFormState extends State<_ReactiveSelectionForm> {
  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      'terms': FormControl<bool>(
        value: false,
        validators: [
          Validators.delegate(
            (control) => control.value == true
                ? null
                : <String, dynamic>{'requiredTrue': true},
          ),
        ],
      ),
      'notifications': FormControl<bool>(value: true),
      'plan': FormControl<int>(validators: [Validators.required]),
      'city': FormControl<int>(validators: [Validators.required]),
      'period': FormControl<int>(validators: [Validators.required]),
      'categories': FormControl<List<int>>(
        validators: [
          Validators.delegate((control) {
            final value = control.value;
            return value is List && value.isNotEmpty
                ? null
                : <String, dynamic>{'required': true};
          }),
        ],
      ),
      'birthDate': FormControl<DateTime>(validators: [Validators.required]),
      'deliveryTime': FormControl<TimeOfDay>(validators: [Validators.required]),
      'vacation': FormControl<DateTimeRange>(validators: [Validators.required]),
      'discount': FormControl<double>(
        value: 0,
        validators: [Validators.min(1)],
      ),
      'quantity': FormControl<num>(value: 0, validators: [Validators.min(1)]),
    });
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _submit() {
    _form.markAllAsTouched();
    if (_form.valid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Formulario válido')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ReactiveForm(
              formGroup: _form,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Reactive Form - Selection',
                    style: tm.textTheme.headingLG.copyWith(
                      color: tm.colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Controles de selección dentro de un ReactiveForm con validación real',
                    style: tm.textTheme.bodySM.copyWith(
                      color: tm.colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 32),
                  TmRadioGroup(
                    labelText: 'Plan',
                    formControlName: 'plan',
                    options: const [
                      TmSelectItem(id: 1, name: 'Básico'),
                      TmSelectItem(id: 2, name: 'Pro'),
                      TmSelectItem(id: 3, name: 'Empresarial'),
                    ],
                    validationMessages: {
                      ValidationMessage.required: (_) => 'Selecciona un plan',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmDropdown(
                    labelText: 'Ciudad',
                    hint: 'Selecciona una ciudad',
                    formControlName: 'city',
                    items: _cityOptions,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'Selecciona una ciudad',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmSegmentedControl(
                    labelText: 'Periodo',
                    formControlName: 'period',
                    expanded: true,
                    items: const [
                      TmSelectItem(id: 1, name: 'Día'),
                      TmSelectItem(id: 2, name: 'Semana'),
                      TmSelectItem(id: 3, name: 'Mes'),
                    ],
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'Selecciona un periodo',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmMultiSelect(
                    labelText: 'Categorías',
                    formControlName: 'categories',
                    options: const [
                      TmSelectItem(id: 1, name: 'Comida'),
                      TmSelectItem(id: 2, name: 'Bebidas'),
                      TmSelectItem(id: 3, name: 'Postres'),
                    ],
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'Selecciona al menos una categoría',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmDatePicker(
                    labelText: 'Fecha de nacimiento',
                    formControlName: 'birthDate',
                    clearable: true,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'La fecha es requerida',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmTimePicker(
                    labelText: 'Hora de entrega',
                    formControlName: 'deliveryTime',
                    clearable: true,
                    validationMessages: {
                      ValidationMessage.required: (_) => 'La hora es requerida',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmDateRangePicker(
                    labelText: 'Periodo de vacaciones',
                    formControlName: 'vacation',
                    clearable: true,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'El periodo es requerido',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmSlider(
                    labelText: 'Descuento (%)',
                    formControlName: 'discount',
                    min: 0,
                    max: 100,
                    divisions: 20,
                    showValue: true,
                    validationMessages: {
                      ValidationMessage.min: (_) => 'Mínimo 1%',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmQuantityInput(
                    labelText: 'Cantidad',
                    formControlName: 'quantity',
                    min: 1,
                    max: 10,
                    validationMessages: {
                      ValidationMessage.min: (_) => 'Mínimo 1',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmCheckbox(
                    label: 'Acepto los términos y condiciones',
                    formControlName: 'terms',
                    validationMessages: {
                      'requiredTrue': (_) => 'Debes aceptar los términos',
                    },
                  ),
                  const SizedBox(height: 8),
                  TmSwitch(
                    label: 'Recibir notificaciones',
                    formControlName: 'notifications',
                  ),
                  const SizedBox(height: 24),
                  TmButton(
                    label: 'Enviar',
                    onPressed: _submit,
                    width: double.infinity,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ========== ALL STATES ==========
