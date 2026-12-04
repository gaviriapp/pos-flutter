import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _items = [TmSelectItem(id: 1, name: 'Medellín'), TmSelectItem(id: 2, name: 'Bogotá')];

const _segments = [TmSelectItem(id: 1, name: 'Día'), TmSelectItem(id: 2, name: 'Semana')];

void main() {
  testWidgets('abre el menú y selecciona en modo plano', (tester) async {
    int? changed;

    await tester.pumpWidget(
      _wrap(TmDropdown(labelText: 'Ciudad', items: _items, value: 1, onChanged: (value) => changed = value)),
    );

    expect(find.text('Medellín'), findsOneWidget);

    await tester.tap(find.byType(DropdownButton<int>));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bogotá').last);
    await tester.pumpAndSettle();

    expect(changed, 2);
  });

  testWidgets('abre el menú al tocar el icono de flecha', (tester) async {
    await tester.pumpWidget(_wrap(TmDropdown(items: _items, value: 1, onChanged: (_) {})));

    await tester.tap(find.byIcon(Icons.keyboard_arrow_down));
    await tester.pumpAndSettle();

    expect(find.text('Bogotá'), findsOneWidget);
  });

  testWidgets('abre el menú al tocar el padding del campo', (tester) async {
    await tester.pumpWidget(_wrap(TmDropdown(items: _items, value: 1, onChanged: (_) {})));

    final fieldTopRight = tester.getTopRight(find.byType(InputDecorator));
    await tester.tapAt(fieldTopRight + const Offset(-6, 12));
    await tester.pumpAndSettle();

    expect(find.text('Bogotá'), findsOneWidget);
  });

  testWidgets('centra el hint dentro del dropdown cuando no hay valor', (tester) async {
    int? selectedValue;

    await tester.pumpWidget(
      _wrap(
        StatefulBuilder(
          builder: (context, setState) {
            return TmDropdown(
              items: _items,
              hint: 'Selecciona una ciudad',
              value: selectedValue,
              onChanged: (value) => setState(() => selectedValue = value),
            );
          },
        ),
      ),
    );

    final hintFinder = find.text('Selecciona una ciudad');
    final dropdownFinder = find.byType(DropdownButton<int>);

    expect(hintFinder, findsOneWidget);
    expect(find.descendant(of: dropdownFinder, matching: hintFinder), findsOneWidget);

    final hintCenter = tester.getCenter(hintFinder);
    final dropdownCenter = tester.getCenter(dropdownFinder);
    expect((hintCenter.dy - dropdownCenter.dy).abs(), lessThan(1));

    await tester.tap(dropdownFinder);
    await tester.pumpAndSettle();
    await tester.tap(find.text(_items.first.name).last);
    await tester.pumpAndSettle();

    expect(hintFinder, findsNothing);
  });

  testWidgets('sincroniza con FormControl', (tester) async {
    final control = FormControl<int>(value: 1);

    await tester.pumpWidget(_wrap(TmDropdown(labelText: 'Ciudad', items: _items, formControl: control)));

    await tester.tap(find.byType(DropdownButton<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bogotá').last);
    await tester.pumpAndSettle();

    expect(control.value, 2);
  });

  testWidgets('muestra error después de touched', (tester) async {
    final control = FormControl<int>(validators: [Validators.required]);

    await tester.pumpWidget(
      _wrap(
        TmDropdown(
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

  testWidgets('muestra errores con form.markAllAsTouched()', (tester) async {
    final form = FormGroup({
      'city': FormControl<int>(validators: [Validators.required]),
      'period': FormControl<int>(validators: [Validators.required]),
    });

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ReactiveForm(
            formGroup: form,
            child: Column(
              children: [
                TmDropdown(
                  labelText: 'Ciudad',
                  items: _items,
                  formControlName: 'city',
                  validationMessages: {ValidationMessage.required: (_) => 'Selecciona una ciudad'},
                ),
                TmSegmentedControl(
                  labelText: 'Periodo',
                  items: _segments,
                  formControlName: 'period',
                  validationMessages: {ValidationMessage.required: (_) => 'Selecciona un periodo'},
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(find.text('Selecciona una ciudad'), findsNothing);
    expect(find.text('Selecciona un periodo'), findsNothing);

    form.markAllAsTouched();
    await tester.pump();

    expect(find.text('Selecciona una ciudad'), findsOneWidget);
    expect(find.text('Selecciona un periodo'), findsOneWidget);
  });
}
