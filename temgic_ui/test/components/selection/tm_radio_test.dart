import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _options = [TmSelectItem(id: 1, name: 'Persona natural'), TmSelectItem(id: 2, name: 'Persona jurídica')];

void main() {
  testWidgets('selecciona una opción en modo plano', (tester) async {
    int? changed;

    await tester.pumpWidget(_wrap(TmRadioGroup(options: _options, value: 1, onChanged: (value) => changed = value)));

    await tester.tap(find.text('Persona jurídica'));
    expect(changed, 2);
  });

  testWidgets('sincroniza con FormControl', (tester) async {
    final control = FormControl<int>(validators: [Validators.required]);

    await tester.pumpWidget(_wrap(TmRadioGroup(options: _options, formControl: control)));

    await tester.tap(find.text('Persona natural'));
    await tester.pump();

    expect(control.value, 1);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<int>(validators: [Validators.required]);

    await tester.pumpWidget(
      _wrap(
        TmRadioGroup(
          labelText: 'Tipo de cliente',
          options: _options,
          formControl: control,
          validationMessages: {ValidationMessage.required: (_) => 'Selecciona un tipo'},
        ),
      ),
    );

    expect(find.text('Selecciona un tipo'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Selecciona un tipo'), findsOneWidget);
  });

  testWidgets('respeta el estado disabled del control', (tester) async {
    final control = FormControl<int>(value: 1, disabled: true);

    await tester.pumpWidget(_wrap(TmRadioGroup(options: _options, formControl: control)));

    final radio = tester.widget<Radio<int>>(find.byType(Radio<int>).first);
    expect(radio.enabled, isFalse);
  });
}
