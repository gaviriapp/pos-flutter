import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

void main() {
  testWidgets('binding con formControl suelto (sin ReactiveForm)', (tester) async {
    final control = FormControl<String>(value: 'inicial');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TmInput<String>(formControl: control, labelText: 'Email'),
        ),
      ),
    );

    expect(find.text('inicial'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'nuevo');
    expect(control.value, 'nuevo');
  });

  testWidgets('binding con formControlName dentro de ReactiveForm', (tester) async {
    final form = FormGroup({'email': FormControl<String>(value: 'a@a.com')});

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ReactiveForm(
            formGroup: form,
            child: TmInput<String>(formControlName: 'email'),
          ),
        ),
      ),
    );

    expect(find.text('a@a.com'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'b@b.com');
    expect(form.control('email').value, 'b@b.com');
  });

  testWidgets('muestra errores después de touched', (tester) async {
    final control = FormControl<String>(validators: [Validators.required]);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TmInput<String>(
            formControl: control,
            validationMessages: {ValidationMessage.required: (_) => 'Requerido'},
          ),
        ),
      ),
    );

    expect(find.text('Requerido'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Requerido'), findsOneWidget);
  });

  testWidgets('onChanged normalizado recibe el valor como String', (tester) async {
    final control = FormControl<String>();
    String? changed;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TmInput<String>(formControl: control, onChanged: (value) => changed = value),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'hola');
    expect(changed, 'hola');
  });

  testWidgets('el estado disabled viene del FormControl', (tester) async {
    final control = FormControl<String>(disabled: true);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: TmInput<String>(formControl: control)),
      ),
    );

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.enabled, isFalse);
  });
}
