import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza label e ícono', (tester) async {
    await tester.pumpWidget(_wrap(const TmTag(label: 'Electrónica', icon: Icons.local_offer_outlined)));

    expect(find.text('Electrónica'), findsOneWidget);
    expect(find.byIcon(Icons.local_offer_outlined), findsOneWidget);
    expect(find.byIcon(Icons.close), findsNothing);
  });

  testWidgets('onRemove dispara al tocar el close', (tester) async {
    var removed = 0;

    await tester.pumpWidget(_wrap(TmTag(label: 'Removible', onRemove: () => removed++)));

    expect(find.byIcon(Icons.close), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    expect(removed, 1);
  });

  testWidgets('estilo outlined usa borde', (tester) async {
    await tester.pumpWidget(_wrap(const TmTag(label: 'Hogar', style: TmTagStyle.outlined)));

    final container = tester.widget<Container>(find.byType(Container).first);
    final decoration = container.decoration! as BoxDecoration;
    expect(decoration.border, isNotNull);
  });
}
