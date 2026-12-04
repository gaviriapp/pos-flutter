import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza label y alterna en modo plano', (tester) async {
    bool? changed;

    await tester.pumpWidget(
      _wrap(TmCheckbox(label: 'Acepto los términos', value: false, onChanged: (value) => changed = value)),
    );

    expect(find.text('Acepto los términos'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    expect(changed, isTrue);
  });

  testWidgets('sincroniza con FormControl', (tester) async {
    final control = FormControl<bool>(value: false);

    await tester.pumpWidget(_wrap(TmCheckbox(label: 'Acepto', formControl: control)));

    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);

    await tester.tap(find.byType(Checkbox));
    await tester.pump();

    expect(control.value, isTrue);
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<bool>(
      value: false,
      validators: [
        Validators.delegate((c) => c.value == true ? null : <String, dynamic>{'requiredTrue': true}),
      ],
    );

    await tester.pumpWidget(
      _wrap(
        TmCheckbox(
          label: 'Acepto',
          formControl: control,
          validationMessages: {'requiredTrue': (_) => 'Debes aceptar los términos'},
        ),
      ),
    );

    expect(find.text('Debes aceptar los términos'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Debes aceptar los términos'), findsOneWidget);
  });

  testWidgets('muestra error al marcar touched (sin updateValueAndValidity)', (tester) async {
    final control = FormControl<bool>(
      value: false,
      validators: [
        Validators.delegate((c) => c.value == true ? null : <String, dynamic>{'requiredTrue': true}),
      ],
    );

    await tester.pumpWidget(
      _wrap(
        TmCheckbox(
          label: 'Acepto',
          formControl: control,
          validationMessages: {'requiredTrue': (_) => 'Debes aceptar los términos'},
        ),
      ),
    );

    expect(find.text('Debes aceptar los términos'), findsNothing);

    control.markAsTouched();
    await tester.pump();

    expect(find.text('Debes aceptar los términos'), findsOneWidget);
  });

  testWidgets('respeta el estado disabled del control', (tester) async {
    final control = FormControl<bool>(value: false, disabled: true);

    await tester.pumpWidget(_wrap(TmCheckbox(label: 'Acepto', formControl: control)));

    expect(tester.widget<Checkbox>(find.byType(Checkbox)).onChanged, isNull);
  });
}
