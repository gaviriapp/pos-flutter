import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza label y valor', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmSlider(labelText: 'Descuento', value: 30, min: 0, max: 100, showValue: true, onChanged: _noop)),
    );

    expect(find.text('Descuento'), findsOneWidget);
    expect(find.text('30'), findsOneWidget);
    expect(find.byType(Slider), findsOneWidget);
  });

  testWidgets('notifica cambios en modo plano', (tester) async {
    double? changed;

    await tester.pumpWidget(_wrap(TmSlider(value: 30, min: 0, max: 100, onChanged: (value) => changed = value)));

    await tester.drag(find.byType(Slider), const Offset(100, 0));

    expect(changed, isNotNull);
    expect(changed, greaterThan(30));
  });

  testWidgets('reactive muestra el valor del control', (tester) async {
    final control = FormControl<double>(value: 40);

    await tester.pumpWidget(_wrap(TmSlider(formControl: control, min: 0, max: 100, showValue: true)));

    expect(find.text('40'), findsOneWidget);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<double>(value: 5, validators: [Validators.min(10)]);

    await tester.pumpWidget(
      _wrap(
        TmSlider(
          formControl: control,
          min: 0,
          max: 100,
          validationMessages: {ValidationMessage.min: (_) => 'Mínimo 10'},
        ),
      ),
    );

    expect(find.text('Mínimo 10'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Mínimo 10'), findsOneWidget);
  });
}

void _noop(double _) {}
