import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra sugerencias y selecciona', (tester) async {
    String? selected;

    await tester.pumpWidget(
      _wrap(
        TmAutocomplete<String>(
          debounce: Duration.zero,
          optionsBuilder: (query) => const [
            'Coca-Cola',
            'Agua Manantial',
          ].where((option) => option.toLowerCase().contains(query.toLowerCase())),
          displayStringForOption: (option) => option,
          itemBuilder: (context, option, query) => TmListTile(title: option),
          onSelected: (option) => selected = option,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'coca');
    await tester.pumpAndSettle();

    expect(find.text('Coca-Cola'), findsOneWidget);

    await tester.tap(find.text('Coca-Cola'));
    await tester.pumpAndSettle();

    expect(selected, 'Coca-Cola');
  });

  testWidgets('muestra estado vacío cuando no hay resultados', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmAutocomplete<String>(
          debounce: Duration.zero,
          optionsBuilder: (query) => const <String>[],
          displayStringForOption: (option) => option,
          itemBuilder: (context, option, query) => TmListTile(title: option),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pumpAndSettle();

    expect(find.text('Sin resultados'), findsOneWidget);
  });

  testWidgets('respeta minQueryLength', (tester) async {
    var calls = 0;

    await tester.pumpWidget(
      _wrap(
        TmAutocomplete<String>(
          debounce: Duration.zero,
          minQueryLength: 3,
          optionsBuilder: (query) {
            calls++;
            return const ['Resultado'];
          },
          displayStringForOption: (option) => option,
          itemBuilder: (context, option, query) => TmListTile(title: option),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pumpAndSettle();

    expect(calls, 0);
    expect(find.text('Resultado'), findsNothing);

    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pumpAndSettle();

    expect(calls, 1);
  });
}
