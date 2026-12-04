import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('muestra el botón de limpiar solo cuando hay texto', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(_wrap(TmSearchInput(controller: controller)));

    expect(find.byIcon(Icons.search_outlined), findsOneWidget);
    expect(find.byIcon(Icons.close), findsNothing);

    await tester.enterText(find.byType(TextField), 'hola');
    await tester.pump();

    expect(find.byIcon(Icons.close), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(controller.text, isEmpty);
    expect(find.byIcon(Icons.close), findsNothing);
  });

  testWidgets('notifica onChanged y onClear al limpiar', (tester) async {
    final controller = TextEditingController(text: 'hola');
    addTearDown(controller.dispose);
    var cleared = false;
    String? changed;

    await tester.pumpWidget(
      _wrap(
        TmSearchInput(controller: controller, onChanged: (value) => changed = value, onClear: () => cleared = true),
      ),
    );
    await tester.pump();

    await tester.tap(find.byIcon(Icons.close));

    expect(cleared, isTrue);
    expect(changed, isEmpty);
  });

  testWidgets('reactive limpia el FormControl', (tester) async {
    final control = FormControl<String>(value: 'hola');

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: TmSearchInput(formControl: control)),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.close), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(control.value, isEmpty);
    expect(find.byIcon(Icons.close), findsNothing);
  });
}
