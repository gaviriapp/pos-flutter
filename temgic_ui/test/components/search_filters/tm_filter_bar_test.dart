import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra chips y acciones', (tester) async {
    var cleared = false;
    var opened = false;

    await tester.pumpWidget(
      _wrap(
        TmFilterBar(
          chips: [
            TmFilterChip(label: 'Disponibles', selected: true, onSelected: (_) {}),
            TmFilterChip(label: 'Ofertas', onSelected: (_) {}),
          ],
          onClearAll: () => cleared = true,
          onOpenFilters: () => opened = true,
        ),
      ),
    );

    expect(find.text('Disponibles'), findsOneWidget);
    expect(find.text('Ofertas'), findsOneWidget);
    expect(find.text('Limpiar'), findsOneWidget);

    await tester.tap(find.text('Limpiar'));
    expect(cleared, isTrue);

    await tester.tap(find.text('Filtros'));
    expect(opened, isTrue);
  });

  testWidgets('sin selección no muestra limpiar', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmFilterBar(
          chips: [TmFilterChip(label: 'Disponibles', onSelected: (_) {})],
          onClearAll: () {},
        ),
      ),
    );

    expect(find.text('Limpiar'), findsNothing);
  });

  testWidgets('sin onOpenFilters no muestra el botón', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmFilterBar(
          chips: [TmFilterChip(label: 'Disponibles', onSelected: (_) {})],
        ),
      ),
    );

    expect(find.text('Filtros'), findsNothing);
  });
}
