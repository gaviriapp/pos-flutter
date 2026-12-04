import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _options = [TmSelectItem(id: 1, name: 'Comida'), TmSelectItem(id: 2, name: 'Bebidas')];

void main() {
  testWidgets('agrega y quita valores en modo plano', (tester) async {
    var current = const [1];

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return _wrap(
            TmMultiSelect(options: _options, value: current, onChanged: (values) => setState(() => current = values)),
          );
        },
      ),
    );

    await tester.tap(find.text('Bebidas'));
    await tester.pump();
    expect(current, [1, 2]);

    await tester.tap(find.text('Comida'));
    await tester.pump();
    expect(current, [2]);
  });

  testWidgets('sincroniza con FormControl<List<T>>', (tester) async {
    final control = FormControl<List<int>>(value: const [1]);

    await tester.pumpWidget(_wrap(TmMultiSelect(options: _options, formControl: control)));

    await tester.tap(find.text('Bebidas'));
    await tester.pump();

    expect(control.value, [1, 2]);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<List<int>>(
      value: const [],
      validators: [
        Validators.delegate((c) => (c.value as List).isNotEmpty ? null : <String, dynamic>{'required': true}),
      ],
    );

    await tester.pumpWidget(
      _wrap(
        TmMultiSelect(
          labelText: 'Categorías',
          options: _options,
          formControl: control,
          validationMessages: {ValidationMessage.required: (_) => 'Selecciona una categoría'},
        ),
      ),
    );

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Selecciona una categoría'), findsOneWidget);
  });
}
