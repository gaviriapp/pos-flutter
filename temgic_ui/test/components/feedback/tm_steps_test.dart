import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

const _steps = [TmStep(label: 'Datos'), TmStep(label: 'Pago'), TmStep(label: 'Confirmación')];

void main() {
  testWidgets('renderiza labels y el paso actual', (tester) async {
    await tester.pumpWidget(_wrap(const TmSteps(currentStep: 1, steps: _steps)));

    expect(find.text('Datos'), findsOneWidget);
    expect(find.text('Pago'), findsOneWidget);
    expect(find.text('Confirmación'), findsOneWidget);

    // Completado muestra check; pendientes muestran su número.
    expect(find.byIcon(Icons.check), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('muestra el contador de pasos', (tester) async {
    await tester.pumpWidget(_wrap(const TmSteps(currentStep: 1, steps: _steps, showStepCount: true)));

    expect(find.text('Paso 2 de 3'), findsOneWidget);
  });

  testWidgets('orientación vertical', (tester) async {
    await tester.pumpWidget(_wrap(const TmSteps(currentStep: 0, steps: _steps, orientation: Axis.vertical)));

    expect(find.text('Datos'), findsOneWidget);
    expect(find.text('Confirmación'), findsOneWidget);
  });
}
