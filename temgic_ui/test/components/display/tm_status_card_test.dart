import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    home: Scaffold(body: Center(child: child)),
  );
}

BoxDecoration _cardDecoration(WidgetTester tester) {
  final container = tester.widget<Container>(
    find.descendant(of: find.byType(TmStatusCard), matching: find.byType(Container)).first,
  );
  return container.decoration! as BoxDecoration;
}

void main() {
  testWidgets('renderiza título, subtítulo, highlight y footer', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmStatusCard(
          title: 'Order ID #100084',
          subtitle: 'En sitio',
          subtitleIcon: Icons.table_restaurant_outlined,
          highlightLabel: 'Hora del pedido',
          highlightValue: 'Confirmado',
          highlightDescription: '05/07/2025 | 8:04 PM',
          footerLeft: '2 artículos',
          footerRight: 'En sitio',
        ),
      ),
    );

    expect(find.text('Order ID #100084'), findsOneWidget);
    expect(find.text('En sitio'), findsNWidgets(2));
    expect(find.byIcon(Icons.table_restaurant_outlined), findsOneWidget);
    expect(find.text('HORA DEL PEDIDO'), findsOneWidget);
    expect(find.text('Confirmado'), findsOneWidget);
    expect(find.text('05/07/2025 | 8:04 PM'), findsOneWidget);
    expect(find.text('2 artículos'), findsOneWidget);
  });

  testWidgets('usa el color de la variante en el bloque destacado', (tester) async {
    const customSubtle = Color(0xFFE0FFE0);
    const customStrong = Color(0xFF00AA00);
    final theme = TmTheme.light(
      colors: TmColorScheme.light().copyWith(
        success: customStrong,
        successHover: customStrong,
        successSubtle: customSubtle,
      ),
    );

    await tester.pumpWidget(
      _wrap(
        const TmStatusCard(title: 'Título', highlightValue: 'Listo', highlightVariant: TmStatusVariant.success),
        theme: theme,
      ),
    );

    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == customSubtle,
      ),
      findsOneWidget,
    );

    final value = tester.widget<Text>(find.text('Listo'));
    expect(value.style?.color, customStrong);
  });

  testWidgets('selected usa el borde primary', (tester) async {
    await tester.pumpWidget(_wrap(const TmStatusCard(title: 'Título', highlightValue: 'Valor', selected: true)));

    final border = _cardDecoration(tester).border! as Border;
    expect(border.top.color, TmColorScheme.light().primary);
    expect(border.top.width, 2);
  });

  testWidgets('onTap dispara el callback', (tester) async {
    var tapped = 0;

    await tester.pumpWidget(_wrap(TmStatusCard(title: 'Título', highlightValue: 'Valor', onTap: () => tapped++)));

    await tester.tap(find.byType(TmStatusCard));
    expect(tapped, 1);
  });

  testWidgets('titleWidget tiene prioridad sobre title', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmStatusCard(title: 'Título', titleWidget: Text('Custom'), highlightValue: 'Valor')),
    );

    expect(find.text('Custom'), findsOneWidget);
    expect(find.text('Título'), findsNothing);
  });

  testWidgets('sin highlightLabel el valor va a la izquierda', (tester) async {
    await tester.pumpWidget(_wrap(const TmStatusCard(title: 'Título', highlightValue: 'Valor')));

    expect(find.text('Valor'), findsOneWidget);
    expect(find.descendant(of: find.byType(TmStatusCard), matching: find.byType(Row)), findsNothing);
  });
}
