import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('incrementa y decrementa en modo plano', (tester) async {
    num current = 1;

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return _wrap(
            TmQuantityInput(value: current, min: 0, max: 10, onChanged: (value) => setState(() => current = value)),
          );
        },
      ),
    );

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(current, 2);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(current, 1);
  });

  testWidgets('deshabilita los botones en min y max', (tester) async {
    await tester.pumpWidget(_wrap(const TmQuantityInput(value: 0, min: 0, max: 0, onChanged: _noop)));

    final buttons = find.byType(TextButton);
    expect(tester.widget<TextButton>(buttons.first).onPressed, isNull);
    expect(tester.widget<TextButton>(buttons.last).onPressed, isNull);
  });

  testWidgets('reactive sincroniza con FormControl', (tester) async {
    final control = FormControl<num>(value: 1);

    await tester.pumpWidget(_wrap(TmQuantityInput(formControl: control, min: 0, max: 10)));

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(control.value, 2);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<num>(value: 0, validators: [Validators.min(1)]);

    await tester.pumpWidget(
      _wrap(
        TmQuantityInput(
          formControl: control,
          min: 0,
          max: 10,
          validationMessages: {ValidationMessage.min: (_) => 'Mínimo 1'},
        ),
      ),
    );

    expect(find.text('Mínimo 1'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Mínimo 1'), findsOneWidget);
  });
}

void _noop(num _) {}
