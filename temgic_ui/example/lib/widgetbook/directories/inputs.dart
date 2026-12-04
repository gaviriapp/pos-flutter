import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

enum _FieldIcon { none, email, lock, person, phone, calendar }

final inputsDirectory = WidgetbookComponent(
  name: 'Inputs',
  useCases: [
    WidgetbookUseCase(
      name: 'Text Input',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Label text',
        );
        final hint = context.knobs.string(
          label: 'Hint',
          initialValue: 'Ingrese su texto',
        );
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'Texto de soporte',
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final errorText = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Este campo tiene un error',
              )
            : null;
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final readOnly = context.knobs.boolean(
          label: 'Read Only',
          initialValue: false,
        );
        final showCounter = context.knobs.boolean(
          label: 'Show Counter',
          initialValue: false,
        );
        final maxLength = showCounter
            ? context.knobs.int.slider(
                label: 'Max Length',
                initialValue: 50,
                min: 10,
                max: 200,
              )
            : null;
        final prefixIcon = _iconFor(
          context.knobs.object.dropdown(
            label: 'Prefix Icon',
            options: _FieldIcon.values,
            initialOption: _FieldIcon.none,
            labelBuilder: _iconLabel,
          ),
        );
        final suffixIcon = _iconFor(
          context.knobs.object.dropdown(
            label: 'Suffix Icon',
            options: _FieldIcon.values,
            initialOption: _FieldIcon.none,
            labelBuilder: _iconLabel,
          ),
        );

        return _Preview(
          child: TmInput(
            labelText: label.isEmpty ? null : label,
            hintText: hint.isEmpty ? null : hint,
            helperText: helper?.isEmpty ?? true ? null : helper,
            errorText: errorText,
            enabled: enabled,
            readOnly: readOnly,
            showCounter: showCounter,
            maxLength: maxLength,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Text Area',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Notas',
        );
        final hint = context.knobs.string(
          label: 'Hint',
          initialValue: 'Escribe tus notas',
        );
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'Texto de soporte',
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final errorText = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Este campo tiene un error',
              )
            : null;
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final showCounter = context.knobs.boolean(
          label: 'Show Counter',
          initialValue: true,
        );
        final maxLength = showCounter
            ? context.knobs.int.slider(
                label: 'Max Length',
                initialValue: 200,
                min: 50,
                max: 500,
              )
            : null;
        final minLines = context.knobs.int.slider(
          label: 'Min Lines',
          initialValue: 3,
          min: 1,
          max: 6,
        );
        final maxLines = context.knobs.int.slider(
          label: 'Max Lines',
          initialValue: 6,
          min: 1,
          max: 12,
        );

        return _Preview(
          child: TmTextArea(
            labelText: label.isEmpty ? null : label,
            hintText: hint.isEmpty ? null : hint,
            helperText: helper?.isEmpty ?? true ? null : helper,
            errorText: errorText,
            enabled: enabled,
            showCounter: showCounter,
            maxLength: maxLength,
            minLines: minLines,
            maxLines: math.max(minLines, maxLines),
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Password',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Contraseña',
        );
        final hint = context.knobs.string(
          label: 'Hint',
          initialValue: 'Ingrese su contraseña',
        );
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'Mínimo 8 caracteres',
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final errorText = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'La contraseña es requerida',
              )
            : null;
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final showPrefixIcon = context.knobs.boolean(
          label: 'Prefix Lock Icon',
          initialValue: true,
        );

        return _Preview(
          child: TmPasswordInput(
            labelText: label.isEmpty ? null : label,
            hintText: hint.isEmpty ? null : hint,
            helperText: helper?.isEmpty ?? true ? null : helper,
            errorText: errorText,
            enabled: enabled,
            prefixIcon: showPrefixIcon ? const Icon(Icons.lock_outlined) : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Search',
      builder: (context) {
        final hint = context.knobs.string(
          label: 'Hint',
          initialValue: 'Buscar...',
        );
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'Ingrese término de búsqueda',
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final showLabel = context.knobs.boolean(
          label: 'Show Label',
          initialValue: false,
        );

        return _Preview(
          child: TmSearchInput(
            labelText: showLabel ? 'Buscar' : null,
            hintText: hint.isEmpty ? null : hint,
            helperText: helper?.isEmpty ?? true ? null : helper,
            enabled: enabled,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Number',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Cantidad',
        );
        final hint = context.knobs.string(label: 'Hint', initialValue: '0');
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'Solo números',
        );
        final showError = context.knobs.boolean(
          label: 'Show Error',
          initialValue: false,
        );
        final errorText = showError
            ? context.knobs.string(
                label: 'Error Message',
                initialValue: 'Ingrese un número válido',
              )
            : null;
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final readOnly = context.knobs.boolean(
          label: 'Read Only',
          initialValue: false,
        );
        final allowDecimals = context.knobs.boolean(
          label: 'Allow Decimals',
          initialValue: false,
        );
        final allowNegative = context.knobs.boolean(
          label: 'Allow Negative',
          initialValue: false,
        );

        return _Preview(
          child: TmNumberInput(
            labelText: label.isEmpty ? null : label,
            hintText: hint.isEmpty ? null : hint,
            helperText: helper?.isEmpty ?? true ? null : helper,
            errorText: errorText,
            enabled: enabled,
            readOnly: readOnly,
            allowDecimals: allowDecimals,
            allowNegative: allowNegative,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Numeric Keypad',
      builder: (context) {
        final decimal = context.knobs.boolean(
          label: 'Decimal',
          initialValue: false,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );

        return _Preview(
          child: _NumericKeypadDemo(decimal: decimal, enabled: enabled),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Reactive Form',
      builder: (context) => const _ReactiveFormExample(),
    ),
    WidgetbookUseCase(
      name: 'All States',
      builder: (context) => const _AllStatesView(),
    ),
  ],
);

class _NumericKeypadDemo extends StatefulWidget {
  const _NumericKeypadDemo({required this.decimal, required this.enabled});

  final bool decimal;
  final bool enabled;

  @override
  State<_NumericKeypadDemo> createState() => _NumericKeypadDemoState();
}

class _NumericKeypadDemoState extends State<_NumericKeypadDemo> {
  String _value = '';

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(TmSpacing.md),
          alignment: Alignment.centerRight,
          decoration: BoxDecoration(
            color: tm.colors.surfaceVariant,
            borderRadius: BorderRadius.circular(TmRadius.md),
          ),
          child: Text(
            _value.isEmpty ? '0' : _value,
            style: tm.textTheme.headingLG.copyWith(
              color: tm.colors.textPrimary,
            ),
          ),
        ),
        const SizedBox(height: TmSpacing.md),
        TmNumericKeypad(
          decimal: widget.decimal,
          enabled: widget.enabled,
          onKey: (key) => setState(() => _value += key),
          onBackspace: () => setState(
            () => _value = _value.isEmpty
                ? ''
                : _value.substring(0, _value.length - 1),
          ),
          onClear: () => setState(() => _value = ''),
        ),
      ],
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

String _iconLabel(_FieldIcon icon) {
  switch (icon) {
    case _FieldIcon.none:
      return 'None';
    case _FieldIcon.email:
      return 'Email';
    case _FieldIcon.lock:
      return 'Lock';
    case _FieldIcon.person:
      return 'Person';
    case _FieldIcon.phone:
      return 'Phone';
    case _FieldIcon.calendar:
      return 'Calendar';
  }
}

Widget? _iconFor(_FieldIcon icon) {
  switch (icon) {
    case _FieldIcon.none:
      return null;
    case _FieldIcon.email:
      return const Icon(Icons.email_outlined);
    case _FieldIcon.lock:
      return const Icon(Icons.lock_outlined);
    case _FieldIcon.person:
      return const Icon(Icons.person_outlined);
    case _FieldIcon.phone:
      return const Icon(Icons.phone_outlined);
    case _FieldIcon.calendar:
      return const Icon(Icons.calendar_today_outlined);
  }
}

class _ReactiveFormExample extends StatefulWidget {
  const _ReactiveFormExample();

  @override
  State<_ReactiveFormExample> createState() => _ReactiveFormExampleState();
}

class _ReactiveFormExampleState extends State<_ReactiveFormExample> {
  late final FormGroup _form;

  @override
  void initState() {
    super.initState();
    _form = FormGroup({
      'name': FormControl<String>(validators: [Validators.required]),
      'email': FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
      'password': FormControl<String>(
        validators: [Validators.required, Validators.minLength(8)],
      ),
      'quantity': FormControl<int>(validators: [Validators.required]),
      'notes': FormControl<String>(validators: [Validators.required]),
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
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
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
                  const Text(
                    'Reactive Form',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF212121),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Inputs unificados dentro de un ReactiveForm con validación real',
                    style: TextStyle(fontSize: 16, color: Color(0xFF757575)),
                  ),
                  const SizedBox(height: 32),
                  TmInput(
                    formControlName: 'name',
                    labelText: 'Nombre',
                    hintText: 'Ingrese su nombre',
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'El nombre es requerido',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmInput(
                    formControlName: 'email',
                    labelText: 'Email',
                    hintText: 'Ingrese su email',
                    keyboardType: TextInputType.emailAddress,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'El email es requerido',
                      ValidationMessage.email: (_) => 'Email inválido',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmPasswordInput(
                    formControlName: 'password',
                    labelText: 'Contraseña',
                    hintText: 'Ingrese su contraseña',
                    helperText: 'Mínimo 8 caracteres',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'La contraseña es requerida',
                      ValidationMessage.minLength: (_) => 'Mínimo 8 caracteres',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmNumberInput(
                    formControlName: 'quantity',
                    labelText: 'Cantidad',
                    hintText: '0',
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'La cantidad es requerida',
                    },
                  ),
                  const SizedBox(height: 16),
                  TmTextArea(
                    formControlName: 'notes',
                    labelText: 'Notas',
                    hintText: 'Notas adicionales',
                    maxLength: 200,
                    showCounter: true,
                    validationMessages: {
                      ValidationMessage.required: (_) =>
                          'Las notas son requeridas',
                    },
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

class _AllStatesView extends StatelessWidget {
  const _AllStatesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Inputs - All States',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Todos los componentes de la sección Inputs con sus estados',
              style: TextStyle(fontSize: 16, color: Color(0xFF757575)),
            ),
            const SizedBox(height: 32),
            _buildSection(
              'Text Input',
              children: [
                const TmInput(
                  labelText: 'Default',
                  hintText: 'Ingrese su texto',
                  helperText: 'Texto de soporte',
                ),
                const SizedBox(height: 16),
                const TmInput(
                  labelText: 'Error',
                  hintText: 'Ingrese su texto',
                  errorText: 'Este campo tiene un error',
                ),
                const SizedBox(height: 16),
                const TmInput(
                  labelText: 'Disabled',
                  hintText: 'Ingrese su texto',
                  enabled: false,
                ),
                const SizedBox(height: 16),
                const TmInput(
                  labelText: 'Read Only',
                  hintText: 'Ingrese su texto',
                  readOnly: true,
                ),
              ],
            ),
            _buildSection(
              'Text Area',
              children: [
                const TmTextArea(
                  labelText: 'Default',
                  hintText: 'Escribe tus notas',
                  maxLength: 200,
                  showCounter: true,
                ),
                const SizedBox(height: 16),
                const TmTextArea(
                  labelText: 'Error',
                  hintText: 'Escribe tus notas',
                  errorText: 'Este campo tiene un error',
                ),
                const SizedBox(height: 16),
                const TmTextArea(
                  labelText: 'Disabled',
                  hintText: 'Escribe tus notas',
                  enabled: false,
                ),
              ],
            ),
            _buildSection(
              'Password',
              children: [
                const TmPasswordInput(
                  labelText: 'Default',
                  hintText: 'Ingrese su contraseña',
                  helperText: 'Mínimo 8 caracteres',
                  prefixIcon: Icon(Icons.lock_outlined),
                ),
                const SizedBox(height: 16),
                const TmPasswordInput(
                  labelText: 'Error',
                  hintText: 'Ingrese su contraseña',
                  errorText: 'La contraseña es requerida',
                ),
                const SizedBox(height: 16),
                const TmPasswordInput(
                  labelText: 'Disabled',
                  hintText: 'Ingrese su contraseña',
                  enabled: false,
                ),
              ],
            ),
            _buildSection(
              'Search',
              children: [
                const TmSearchInput(
                  hintText: 'Buscar...',
                  helperText: 'Ingrese término de búsqueda',
                ),
                const SizedBox(height: 16),
                const TmSearchInput(hintText: 'Buscar...', enabled: false),
              ],
            ),
            _buildSection(
              'Number',
              children: [
                const TmNumberInput(
                  labelText: 'Enteros',
                  hintText: '0',
                  helperText: 'Solo números enteros',
                ),
                const SizedBox(height: 16),
                const TmNumberInput(
                  labelText: 'Decimales',
                  hintText: '0.0',
                  allowDecimals: true,
                  helperText: 'Permite decimales',
                ),
                const SizedBox(height: 16),
                const TmNumberInput(
                  labelText: 'Error',
                  hintText: '0',
                  errorText: 'Ingrese un número válido',
                ),
                const SizedBox(height: 16),
                const TmNumberInput(
                  labelText: 'Disabled',
                  hintText: '0',
                  enabled: false,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, {required List<Widget> children}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF212121),
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}
