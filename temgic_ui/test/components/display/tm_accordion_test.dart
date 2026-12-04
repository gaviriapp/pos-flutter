import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

const _items = [
  TmAccordionItem(title: 'Detalles', content: Text('Contenido detalles')),
  TmAccordionItem(title: 'Envío', content: Text('Contenido envío')),
  TmAccordionItem(title: 'Deshabilitado', content: Text('Contenido deshabilitado'), enabled: false),
];

void main() {
  testWidgets('expande y colapsa al tocar el header', (tester) async {
    await tester.pumpWidget(_wrap(const TmAccordion(items: _items)));

    expect(find.text('Contenido detalles'), findsNothing);

    await tester.tap(find.text('Detalles'));
    await tester.pumpAndSettle();
    expect(find.text('Contenido detalles'), findsOneWidget);

    await tester.tap(find.text('Detalles'));
    await tester.pumpAndSettle();
    expect(find.text('Contenido detalles'), findsNothing);
  });

  testWidgets('el contenido expandido se alinea a la izquierda con el título', (tester) async {
    await tester.pumpWidget(_wrap(const TmAccordion(items: _items, initiallyExpanded: {0})));

    final titleLeft = tester.getTopLeft(find.text('Detalles')).dx;
    final contentLeft = tester.getTopLeft(find.text('Contenido detalles')).dx;

    expect(contentLeft, moreOrLessEquals(titleLeft));
  });

  testWidgets('con allowMultiple false cierra el anterior', (tester) async {
    await tester.pumpWidget(_wrap(const TmAccordion(items: _items, initiallyExpanded: {0})));

    expect(find.text('Contenido detalles'), findsOneWidget);

    await tester.tap(find.text('Envío'));
    await tester.pumpAndSettle();

    expect(find.text('Contenido envío'), findsOneWidget);
    expect(find.text('Contenido detalles'), findsNothing);
  });

  testWidgets('con allowMultiple true mantiene ambos', (tester) async {
    await tester.pumpWidget(_wrap(const TmAccordion(items: _items, allowMultiple: true, initiallyExpanded: {0})));

    await tester.tap(find.text('Envío'));
    await tester.pumpAndSettle();

    expect(find.text('Contenido detalles'), findsOneWidget);
    expect(find.text('Contenido envío'), findsOneWidget);
  });

  testWidgets('el item deshabilitado no expande', (tester) async {
    await tester.pumpWidget(_wrap(const TmAccordion(items: _items)));

    await tester.tap(find.text('Deshabilitado'));
    await tester.pumpAndSettle();

    expect(find.text('Contenido deshabilitado'), findsNothing);
  });

  testWidgets('collapsedTrailing solo se muestra colapsado', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmAccordion(
          items: [
            TmAccordionItem(
              title: 'Catálogo',
              content: Text('Contenido catálogo'),
              collapsedTrailing: Text('Sin acceso'),
            ),
          ],
        ),
      ),
    );

    expect(find.text('Sin acceso'), findsOneWidget);

    await tester.tap(find.text('Catálogo'));
    await tester.pumpAndSettle();

    expect(find.text('Contenido catálogo'), findsOneWidget);
    expect(find.text('Sin acceso'), findsNothing);
  });
}
