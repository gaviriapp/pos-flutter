import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra el valor formateado dd/MM/yyyy', (tester) async {
    await tester.pumpWidget(_wrap(TmDatePicker(labelText: 'Fecha', value: DateTime(2024, 5, 20), onChanged: (_) {})));

    expect(find.text('20/05/2024'), findsOneWidget);
  });

  testWidgets('abre el diálogo y confirma', (tester) async {
    DateTime? changed;

    await tester.pumpWidget(
      _wrap(TmDatePicker(labelText: 'Fecha', hint: 'Selecciona una fecha', onChanged: (value) => changed = value)),
    );

    await tester.tap(find.text('Selecciona una fecha'));
    await tester.pumpAndSettle();

    expect(find.byType(DatePickerDialog), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(changed, isNotNull);
  });

  testWidgets('clearable limpia el valor', (tester) async {
    DateTime? changed = DateTime(2024, 5, 20);

    await tester.pumpWidget(
      _wrap(TmDatePicker(labelText: 'Fecha', value: changed, clearable: true, onChanged: (value) => changed = value)),
    );

    await tester.tap(find.byIcon(Icons.close));
    expect(changed, isNull);
  });

  testWidgets('reactive muestra el valor del control', (tester) async {
    final control = FormControl<DateTime>(value: DateTime(2024, 1, 15));

    await tester.pumpWidget(_wrap(TmDatePicker(labelText: 'Fecha', formControl: control)));

    expect(find.text('15/01/2024'), findsOneWidget);
  });

  testWidgets('muestra error con form.markAllAsTouched()', (tester) async {
    final form = FormGroup({
      'birthDate': FormControl<DateTime>(validators: [Validators.required]),
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ReactiveForm(
            formGroup: form,
            child: TmDatePicker(
              labelText: 'Fecha',
              formControlName: 'birthDate',
              validationMessages: {ValidationMessage.required: (_) => 'La fecha es requerida'},
            ),
          ),
        ),
      ),
    );

    expect(find.text('La fecha es requerida'), findsNothing);

    form.markAllAsTouched();
    await tester.pump();

    expect(find.text('La fecha es requerida'), findsOneWidget);
  });
}
