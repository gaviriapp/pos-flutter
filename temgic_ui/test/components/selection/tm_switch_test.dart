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
      _wrap(TmSwitch(label: 'Notificaciones', value: true, onChanged: (value) => changed = value)),
    );

    expect(find.text('Notificaciones'), findsOneWidget);

    await tester.tap(find.byType(Switch));
    expect(changed, isFalse);
  });

  testWidgets('sincroniza con FormControl', (tester) async {
    final control = FormControl<bool>(value: false);

    await tester.pumpWidget(_wrap(TmSwitch(label: 'Notificaciones', formControl: control)));

    await tester.tap(find.byType(Switch));
    await tester.pump();

    expect(control.value, isTrue);
  });

  testWidgets('respeta el estado disabled del control', (tester) async {
    final control = FormControl<bool>(value: true, disabled: true);

    await tester.pumpWidget(_wrap(TmSwitch(label: 'Notificaciones', formControl: control)));

    expect(tester.widget<Switch>(find.byType(Switch)).onChanged, isNull);
  });
}
