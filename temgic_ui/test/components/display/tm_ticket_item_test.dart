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
  testWidgets('modo editable: stepper, eliminar y precio', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmTicketItem(
          title: 'Crispy Chicken Tenders',
          variation: 'Dip (Garlic Mayo, BBQ Sauce)',
          badge: TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error),
          quantity: 2,
          price: '\$16.00',
          onQuantityChanged: _noop,
          onRemove: _noopVoid,
        ),
      ),
    );

    expect(find.text('Crispy Chicken Tenders'), findsOneWidget);
    expect(find.text('Dip (Garlic Mayo, BBQ Sauce)'), findsOneWidget);
    expect(find.text('Non-Veg'), findsOneWidget);
    expect(find.text('\$16.00'), findsOneWidget);
    expect(find.byType(TmQuantityInput), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    expect(find.text('2x'), findsNothing);
  });

  testWidgets('modo KDS: badge de cantidad, sin precio ni controles', (tester) async {
    await tester.pumpWidget(_wrap(const TmTicketItem(title: 'Fresh Lime', quantity: 2, showDivider: true)));

    expect(find.text('2x'), findsOneWidget);
    expect(find.byType(TmQuantityInput), findsNothing);
    expect(find.byIcon(Icons.delete_outline), findsNothing);
    expect(find.byType(TmPerforatedDivider), findsOneWidget);
  });

  testWidgets('muestra la nota del ítem con TmNote inline', (tester) async {
    await tester.pumpWidget(_wrap(const TmTicketItem(title: 'Burger', note: 'Sin cebolla')));

    expect(find.text('Sin cebolla'), findsOneWidget);
    expect(find.byType(TmNote), findsOneWidget);
  });

  testWidgets('onQuantityChanged dispara', (tester) async {
    num? value;

    await tester.pumpWidget(_wrap(TmTicketItem(title: 'Ítem', quantity: 1, onQuantityChanged: (q) => value = q)));

    await tester.tap(find.byIcon(Icons.add));
    expect(value, 2);
  });

  testWidgets('onRemove dispara', (tester) async {
    var removed = false;

    await tester.pumpWidget(_wrap(TmTicketItem(title: 'Ítem', quantity: 1, onRemove: () => removed = true)));

    await tester.tap(find.byIcon(Icons.delete_outline));
    expect(removed, isTrue);
  });

  testWidgets('el badge de cantidad usa el color primario del tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    final theme = TmTheme.light(
      colors: TmColorScheme.light().copyWith(primary: customPrimary, primarySubtle: const Color(0xFFEDE9FE)),
    );

    await tester.pumpWidget(_wrap(const TmTicketItem(title: 'Ítem', quantity: 2), theme: theme));

    final text = tester.widget<Text>(find.text('2x'));
    expect(text.style?.color, customPrimary);
  });
}

void _noop(num _) {}

void _noopVoid() {}
