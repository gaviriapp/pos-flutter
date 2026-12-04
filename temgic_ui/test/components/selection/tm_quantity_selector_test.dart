import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra el valor y los botones', (tester) async {
    await tester.pumpWidget(_wrap(TmQuantitySelector(value: 3, onChanged: (_) {})));

    expect(find.text('3'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
    expect(find.byIcon(Icons.remove), findsOneWidget);
  });

  testWidgets('+ y - notifican la cantidad correcta', (tester) async {
    final values = <num>[];
    await tester.pumpWidget(_wrap(TmQuantitySelector(value: 2, min: 0, max: 10, onChanged: values.add)));

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.remove));

    expect(values, [3, 1]);
  });

  testWidgets('deshabilita el decremento en el mínimo', (tester) async {
    var calls = 0;
    await tester.pumpWidget(_wrap(TmQuantitySelector(value: 0, min: 0, max: 5, onChanged: (_) => calls++)));

    await tester.tap(find.byIcon(Icons.remove));
    expect(calls, 0);

    await tester.tap(find.byIcon(Icons.add));
    expect(calls, 1);
  });

  testWidgets('deshabilita el incremento en el máximo', (tester) async {
    var calls = 0;
    await tester.pumpWidget(_wrap(TmQuantitySelector(value: 5, min: 0, max: 5, onChanged: (_) => calls++)));

    await tester.tap(find.byIcon(Icons.add));
    expect(calls, 0);

    await tester.tap(find.byIcon(Icons.remove));
    expect(calls, 1);
  });

  testWidgets('con enabled false no interactúa', (tester) async {
    var calls = 0;
    await tester.pumpWidget(_wrap(TmQuantitySelector(value: 2, enabled: false, onChanged: (_) => calls++)));

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.remove));

    expect(calls, 0);
  });

  testWidgets('la variante pill notifica la cantidad correcta', (tester) async {
    final values = <num>[];
    await tester.pumpWidget(
      _wrap(
        TmQuantitySelector(value: 1, min: 0, max: 5, variant: TmQuantitySelectorVariant.pill, onChanged: values.add),
      ),
    );

    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.remove));

    expect(values, [2, 0]);
  });

  testWidgets('la variante pill usa el color primario del tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(primary: customPrimary));

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Center(
            child: TmQuantitySelector(value: 1, variant: TmQuantitySelectorVariant.pill, onChanged: (_) {}),
          ),
        ),
      ),
    );

    final capsule = tester.widget<Container>(
      find.descendant(of: find.byType(TmQuantitySelector), matching: find.byType(Container)).first,
    );
    final decoration = capsule.decoration as BoxDecoration;
    expect(decoration.color, customPrimary);
  });
}
