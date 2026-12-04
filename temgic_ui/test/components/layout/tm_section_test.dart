import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('renderiza title, subtitle, trailing y child', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmSection(
          title: 'Datos personales',
          subtitle: 'Información básica',
          trailing: TextButton(onPressed: () {}, child: const Text('Editar')),
          child: const Text('Contenido'),
        ),
      ),
    );

    expect(find.text('Datos personales'), findsOneWidget);
    expect(find.text('Información básica'), findsOneWidget);
    expect(find.text('Editar'), findsOneWidget);
    expect(find.text('Contenido'), findsOneWidget);
  });

  testWidgets('sin header no renderiza Row y muestra el child', (tester) async {
    await tester.pumpWidget(_wrap(const TmSection(child: Text('Contenido'))));

    expect(find.text('Contenido'), findsOneWidget);
    expect(find.descendant(of: find.byType(TmSection), matching: find.byType(Row)), findsNothing);
  });

  testWidgets('usa el spacing entre header y contenido', (tester) async {
    await tester.pumpWidget(_wrap(const TmSection(title: 'Título', spacing: TmSpacing.lg, child: Text('Contenido'))));

    expect(
      find.descendant(
        of: find.byType(TmSection),
        matching: find.byWidgetPredicate((widget) => widget is SizedBox && widget.height == TmSpacing.lg),
      ),
      findsOneWidget,
    );
  });
}
