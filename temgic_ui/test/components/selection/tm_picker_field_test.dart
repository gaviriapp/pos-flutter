import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _items = [TmSelectItem(id: 1, name: 'Medellín'), TmSelectItem(id: 2, name: 'Bogotá')];

void main() {
  testWidgets('abre el bottom sheet y selecciona', (tester) async {
    int? changed;

    await tester.pumpWidget(
      _wrap(TmPickerField(labelText: 'Ciudad', items: _items, value: 1, onChanged: (value) => changed = value)),
    );

    expect(find.text('Medellín'), findsOneWidget);

    await tester.tap(find.text('Medellín'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bogotá'));
    await tester.pumpAndSettle();

    expect(changed, 2);
  });

  testWidgets('clearable limpia el valor', (tester) async {
    int? changed = 0;

    await tester.pumpWidget(
      _wrap(
        TmPickerField(
          labelText: 'Ciudad',
          items: _items,
          value: 1,
          clearable: true,
          onChanged: (value) => changed = value,
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.close));
    expect(changed, isNull);
  });

  testWidgets('reactive muestra el label del control', (tester) async {
    final control = FormControl<int>(value: 2);

    await tester.pumpWidget(_wrap(TmPickerField(items: _items, formControl: control)));

    expect(find.text('Bogotá'), findsOneWidget);
  });
}
