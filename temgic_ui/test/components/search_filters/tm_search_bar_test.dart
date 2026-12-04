import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('emite la consulta con debounce', (tester) async {
    final queries = <String>[];

    await tester.pumpWidget(
      _wrap(TmSearchBar(debounce: const Duration(milliseconds: 300), onQueryChanged: queries.add)),
    );

    await tester.enterText(find.byType(TextField), 'coca');
    expect(queries, isEmpty);

    await tester.pump(const Duration(milliseconds: 300));
    expect(queries, ['coca']);
  });

  testWidgets('emite inmediato con debounce cero', (tester) async {
    final queries = <String>[];

    await tester.pumpWidget(_wrap(TmSearchBar(debounce: Duration.zero, onQueryChanged: queries.add)));

    await tester.enterText(find.byType(TextField), 'agua');
    await tester.pump();

    expect(queries, ['agua']);
  });

  testWidgets('limpiar emite vacío y notifica', (tester) async {
    final queries = <String>[];
    var cleared = false;

    await tester.pumpWidget(
      _wrap(
        TmSearchBar(
          debounce: const Duration(milliseconds: 300),
          onQueryChanged: queries.add,
          onClear: () => cleared = true,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'coca');
    await tester.pump(const Duration(milliseconds: 300));
    expect(queries, ['coca']);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(queries.last, isEmpty);
    expect(cleared, isTrue);
  });
}
