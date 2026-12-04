import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza ícono, título, descripción y acción', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmEmptyState(
          icon: Icons.inbox_outlined,
          title: 'Sin pedidos',
          description: 'Cuando recibas pedidos aparecerán aquí.',
          action: TmButton(label: 'Actualizar', onPressed: () {}),
        ),
      ),
    );

    expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
    expect(find.text('Sin pedidos'), findsOneWidget);
    expect(find.text('Cuando recibas pedidos aparecerán aquí.'), findsOneWidget);
    expect(find.text('Actualizar'), findsOneWidget);
  });

  testWidgets('sin ícono ni acción solo muestra los textos', (tester) async {
    await tester.pumpWidget(_wrap(const TmEmptyState(title: 'Sin resultados')));

    expect(find.text('Sin resultados'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
    expect(find.byType(TmButton), findsNothing);
  });
}
