import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _items = [
  TmSelectItem(id: 1, name: 'Medellín'),
  TmSelectItem(id: 2, name: 'Bogotá'),
  TmSelectItem(id: 3, name: 'Cali'),
];

void main() {
  testWidgets('abre el sheet, filtra y selecciona', (tester) async {
    int? value;

    await tester.pumpWidget(
      _wrap(TmSearchSelect(labelText: 'Ciudad', items: _items, value: 1, onChanged: (newValue) => value = newValue)),
    );

    await tester.tap(find.text('Medellín'));
    await tester.pumpAndSettle();

    expect(find.text('Bogotá'), findsOneWidget);
    expect(find.text('Cali'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'bog');
    await tester.pumpAndSettle();

    expect(find.text('Bogotá'), findsOneWidget);
    expect(find.text('Cali'), findsNothing);

    await tester.tap(find.text('Bogotá'));
    await tester.pumpAndSettle();

    expect(value, 2);
  });

  testWidgets('muestra sin resultados al filtrar', (tester) async {
    await tester.pumpWidget(
      _wrap(TmSearchSelect(labelText: 'Ciudad', hint: 'Selecciona una ciudad', items: _items, onChanged: (_) {})),
    );

    await tester.tap(find.text('Selecciona una ciudad'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();

    expect(find.text('Sin resultados'), findsOneWidget);
  });

  testWidgets('reactive muestra error después de touched', (tester) async {
    final control = FormControl<int>(validators: [Validators.required]);

    await tester.pumpWidget(
      _wrap(
        TmSearchSelect(
          labelText: 'Ciudad',
          items: _items,
          formControl: control,
          validationMessages: {ValidationMessage.required: (_) => 'Selecciona una ciudad'},
        ),
      ),
    );

    expect(find.text('Selecciona una ciudad'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Selecciona una ciudad'), findsOneWidget);
  });
}
