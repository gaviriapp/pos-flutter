import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

BoxDecoration _decorationOf(WidgetTester tester) {
  final container = tester.widget<Container>(
    find.descendant(of: find.byType(TmCard), matching: find.byType(Container)).first,
  );
  return container.decoration! as BoxDecoration;
}

void main() {
  testWidgets('renderiza el contenido con padding por defecto', (tester) async {
    await tester.pumpWidget(_wrap(const TmCard(child: Text('Contenido'))));

    expect(find.text('Contenido'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(TmCard),
        matching: find.byWidgetPredicate(
          (widget) => widget is Padding && widget.padding == const EdgeInsets.all(TmSpacing.md),
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('onTap dispara el callback', (tester) async {
    var tapped = 0;

    await tester.pumpWidget(_wrap(TmCard(onTap: () => tapped++, child: const Text('Contenido'))));

    await tester.tap(find.byType(TmCard));
    expect(tapped, 1);
  });

  testWidgets('variante elevated usa sombra', (tester) async {
    await tester.pumpWidget(_wrap(const TmCard(variant: TmCardVariant.elevated, child: Text('Contenido'))));

    final decoration = _decorationOf(tester);
    expect(decoration.boxShadow, isNotNull);
    expect(decoration.border, isNull);
  });

  testWidgets('variante outlined usa borde', (tester) async {
    await tester.pumpWidget(_wrap(const TmCard(variant: TmCardVariant.outlined, child: Text('Contenido'))));

    final decoration = _decorationOf(tester);
    expect(decoration.border, isNotNull);
    expect(decoration.boxShadow, isNull);
  });

  testWidgets('variante filled usa surfaceVariant', (tester) async {
    await tester.pumpWidget(_wrap(const TmCard(variant: TmCardVariant.filled, child: Text('Contenido'))));

    final decoration = _decorationOf(tester);
    expect(decoration.color, TmColorScheme.light().surfaceVariant);
  });

  testWidgets('selected usa borde primary y sombra', (tester) async {
    await tester.pumpWidget(_wrap(const TmCard(selected: true, child: Text('Contenido'))));

    final decoration = _decorationOf(tester);
    final border = decoration.border! as Border;
    expect(border.top.color, TmColorScheme.light().primary);
    expect(border.top.width, 2);
    expect(decoration.boxShadow, isNotNull);
  });
}
