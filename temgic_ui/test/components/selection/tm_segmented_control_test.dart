import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _items = [
  TmSelectItem(id: 1, name: 'Día'),
  TmSelectItem(id: 2, name: 'Semana'),
  TmSelectItem(id: 3, name: 'Mes'),
];

void main() {
  testWidgets('selecciona un segmento en modo plano', (tester) async {
    int? changed;

    await tester.pumpWidget(_wrap(TmSegmentedControl(items: _items, value: 1, onChanged: (value) => changed = value)));

    await tester.tap(find.text('Mes'));
    expect(changed, 3);
  });

  testWidgets('sincroniza con FormControl', (tester) async {
    final control = FormControl<int>(value: 1);

    await tester.pumpWidget(_wrap(TmSegmentedControl(items: _items, formControl: control)));

    await tester.tap(find.text('Semana'));
    await tester.pump();

    expect(control.value, 2);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<int>(validators: [Validators.required]);

    await tester.pumpWidget(
      _wrap(
        TmSegmentedControl(
          labelText: 'Periodo',
          items: _items,
          formControl: control,
          validationMessages: {ValidationMessage.required: (_) => 'Selecciona un periodo'},
        ),
      ),
    );

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Selecciona un periodo'), findsOneWidget);
  });

  testWidgets('muestra el título arriba', (tester) async {
    await tester.pumpWidget(
      _wrap(TmSegmentedControl(title: '¿Para dónde es el pedido?', items: _items, value: 1, onChanged: (_) {})),
    );

    expect(find.text('¿Para dónde es el pedido?'), findsOneWidget);
  });

  testWidgets('sin borde usa fondo de barra y pinta el seleccionado', (tester) async {
    const selected = Color(0xFF80132A);
    const background = Color(0xFFEBEBEB);

    await tester.pumpWidget(
      _wrap(
        TmSegmentedControl(
          bordered: false,
          backgroundColor: background,
          selectedColor: selected,
          items: _items,
          value: 1,
          onChanged: (_) {},
        ),
      ),
    );

    final container = tester.widget<Container>(
      find.descendant(of: find.byType(TmSegmentedControl), matching: find.byType(Container)).first,
    );
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.color, background);
    expect(decoration.border, isNull);

    final materials = tester.widgetList<Material>(
      find.descendant(of: find.byType(TmSegmentedControl), matching: find.byType(Material)),
    );
    expect(materials.any((material) => material.color == selected), isTrue);
  });
}
