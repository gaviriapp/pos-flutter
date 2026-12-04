import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra el rango formateado', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmDateRangePicker(
          labelText: 'Periodo',
          value: DateTimeRange(start: DateTime(2024, 1, 1), end: DateTime(2024, 1, 31)),
          onChanged: (_) {},
        ),
      ),
    );

    expect(find.text('01/01/2024 - 31/01/2024'), findsOneWidget);
  });

  testWidgets('abre el diálogo de rango', (tester) async {
    await tester.pumpWidget(
      _wrap(TmDateRangePicker(labelText: 'Periodo', hint: 'Selecciona un rango', onChanged: (_) {})),
    );

    await tester.tap(find.text('Selecciona un rango'));
    await tester.pumpAndSettle();

    expect(find.byType(DateRangePickerDialog), findsOneWidget);
  });

  testWidgets('clearable limpia el valor', (tester) async {
    DateTimeRange? changed = DateTimeRange(start: DateTime(2024, 1, 1), end: DateTime(2024, 1, 31));

    await tester.pumpWidget(
      _wrap(
        TmDateRangePicker(labelText: 'Periodo', value: changed, clearable: true, onChanged: (value) => changed = value),
      ),
    );

    await tester.tap(find.byIcon(Icons.close));
    expect(changed, isNull);
  });

  testWidgets('reactive muestra el valor del control', (tester) async {
    final control = FormControl<DateTimeRange>(
      value: DateTimeRange(start: DateTime(2024, 3, 1), end: DateTime(2024, 3, 15)),
    );

    await tester.pumpWidget(_wrap(TmDateRangePicker(labelText: 'Periodo', formControl: control)));

    expect(find.text('01/03/2024 - 15/03/2024'), findsOneWidget);
  });

  testWidgets('muestra error con form.markAllAsTouched()', (tester) async {
    final form = FormGroup({
      'vacation': FormControl<DateTimeRange>(validators: [Validators.required]),
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ReactiveForm(
            formGroup: form,
            child: TmDateRangePicker(
              labelText: 'Periodo',
              formControlName: 'vacation',
              validationMessages: {ValidationMessage.required: (_) => 'El periodo es requerido'},
            ),
          ),
        ),
      ),
    );

    expect(find.text('El periodo es requerido'), findsNothing);

    form.markAllAsTouched();
    await tester.pump();

    expect(find.text('El periodo es requerido'), findsOneWidget);
  });
}
