import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  testWidgets('renderiza título, descripción y precio', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmProductCard(
          title: 'Crispy Chicken Tenders',
          description: 'Golden fried breast tenders with dip',
          price: '\$8.00',
          priceLabel: 'Precio',
        ),
      ),
    );

    expect(find.text('Crispy Chicken Tenders'), findsOneWidget);
    expect(find.text('Golden fried breast tenders with dip'), findsOneWidget);
    expect(find.text('\$8.00'), findsOneWidget);
    expect(find.text('Precio'), findsOneWidget);
  });

  testWidgets('con imagen muestra el área visual y los badges', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmProductCard(
          title: 'Producto',
          image: Text('🍗', style: TextStyle(fontSize: 48)),
          badge: TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error),
          trailingBadge: TmBadge(label: 'Popular', style: TmBadgeStyle.soft),
        ),
      ),
    );

    expect(find.text('🍗'), findsOneWidget);
    expect(find.byType(ClipRRect), findsOneWidget);
    expect(find.text('Non-Veg'), findsOneWidget);
    expect(find.text('Popular'), findsOneWidget);
  });

  testWidgets('sin imagen oculta el área visual', (tester) async {
    await tester.pumpWidget(_wrap(const TmProductCard(title: 'Producto', price: '\$8.00')));

    expect(find.byType(ClipRRect), findsNothing);
  });

  testWidgets('onTap y onAdd disparan sus callbacks', (tester) async {
    var tapped = 0;
    var added = 0;

    await tester.pumpWidget(
      _wrap(TmProductCard(title: 'Producto', price: '\$8.00', onTap: () => tapped++, onAdd: () => added++)),
    );

    await tester.tap(find.byType(TmProductCard));
    expect(tapped, 1);

    await tester.tap(find.byType(TmIconButton));
    expect(added, 1);
  });

  testWidgets('sin onAdd no muestra el botón', (tester) async {
    await tester.pumpWidget(_wrap(const TmProductCard(title: 'Producto', price: '\$8.00')));

    expect(find.byType(TmIconButton), findsNothing);
  });

  testWidgets('el botón usa el color primario del tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(primary: customPrimary));

    await tester.pumpWidget(
      _wrap(
        TmProductCard(title: 'Producto', price: '\$8.00', onAdd: () {}),
        theme: theme,
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.style?.backgroundColor?.resolve(<WidgetState>{}), customPrimary);
  });
}
