import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza label y rango', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmRangeSlider(
          labelText: 'Precio',
          value: RangeValues(20, 60),
          min: 0,
          max: 100,
          showValue: true,
          onChanged: _noop,
        ),
      ),
    );

    expect(find.text('Precio'), findsOneWidget);
    expect(find.text('20 – 60'), findsOneWidget);
    expect(find.byType(RangeSlider), findsOneWidget);
  });

  testWidgets('notifica cambios en modo plano', (tester) async {
    RangeValues? changed;

    await tester.pumpWidget(
      _wrap(TmRangeSlider(value: const RangeValues(20, 60), min: 0, max: 100, onChanged: (values) => changed = values)),
    );

    await tester.drag(find.byType(RangeSlider), const Offset(100, 0));

    expect(changed, isNotNull);
  });

  testWidgets('reactive muestra el rango del control', (tester) async {
    final control = FormControl<RangeValues>(value: const RangeValues(10, 50));

    await tester.pumpWidget(_wrap(TmRangeSlider(formControl: control, min: 0, max: 100, showValue: true)));

    expect(find.text('10 – 50'), findsOneWidget);
  });
}

void _noop(RangeValues _) {}
