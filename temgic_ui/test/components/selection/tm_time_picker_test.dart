import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra el valor en formato 12h', (tester) async {
    await tester.pumpWidget(
      _wrap(TmTimePicker(labelText: 'Hora', value: const TimeOfDay(hour: 15, minute: 30), onChanged: (_) {})),
    );

    expect(find.text('3:30 PM'), findsOneWidget);
  });

  testWidgets('abre el diálogo y confirma', (tester) async {
    TimeOfDay? changed;

    await tester.pumpWidget(
      _wrap(TmTimePicker(labelText: 'Hora', hint: 'Selecciona una hora', onChanged: (value) => changed = value)),
    );

    await tester.tap(find.text('Selecciona una hora'));
    await tester.pumpAndSettle();

    expect(find.byType(TimePickerDialog), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(changed, isNotNull);
  });

  testWidgets('clearable limpia el valor', (tester) async {
    TimeOfDay? changed = const TimeOfDay(hour: 15, minute: 30);

    await tester.pumpWidget(
      _wrap(TmTimePicker(labelText: 'Hora', value: changed, clearable: true, onChanged: (value) => changed = value)),
    );

    await tester.tap(find.byIcon(Icons.close));
    expect(changed, isNull);
  });

  testWidgets('reactive muestra el valor del control', (tester) async {
    final control = FormControl<TimeOfDay>(value: const TimeOfDay(hour: 9, minute: 5));

    await tester.pumpWidget(_wrap(TmTimePicker(labelText: 'Hora', formControl: control)));

    expect(find.text('9:05 AM'), findsOneWidget);
  });

  testWidgets('muestra error con form.markAllAsTouched()', (tester) async {
    final form = FormGroup({
      'deliveryTime': FormControl<TimeOfDay>(validators: [Validators.required]),
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ReactiveForm(
            formGroup: form,
            child: TmTimePicker(
              labelText: 'Hora',
              formControlName: 'deliveryTime',
              validationMessages: {ValidationMessage.required: (_) => 'La hora es requerida'},
            ),
          ),
        ),
      ),
    );

    expect(find.text('La hora es requerida'), findsNothing);

    form.markAllAsTouched();
    await tester.pump();

    expect(find.text('La hora es requerida'), findsOneWidget);
  });
}
