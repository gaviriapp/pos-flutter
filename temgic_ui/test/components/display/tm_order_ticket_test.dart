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
  testWidgets('cart: render completo (header, items, nota, resumen, acciones)', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket.cart(
          title: 'Order# 100084',
          subtitle: 'En sitio • Mesa 04',
          badge: const TmBadge(label: 'Mesa #04'),
          onEdit: _noop,
          height: 600,
          items: const [TmTicketItem(title: 'Crispy Chicken Tenders', quantity: 2, price: '\$16.00')],
          note: const TmNote(message: 'Sin cebolla'),
          summary: const [
            TmTicketSummaryRow(label: 'Subtotal', value: '\$16.00'),
            TmTicketSummaryRow(label: 'IVA (19%)', value: '\$3.04'),
          ],
          totalValue: '\$19.04',
          totalCaption: 'Impuestos incluidos',
          actions: [
            TmButton(label: 'Vaciar', variant: TmButtonVariant.outlined, onPressed: _noop),
            TmButton(label: 'Enviar a cocina', onPressed: _noop),
          ],
        ),
      ),
    );

    expect(find.text('Order# 100084'), findsOneWidget);
    expect(find.text('En sitio • Mesa 04'), findsOneWidget);
    expect(find.text('Mesa #04'), findsOneWidget);
    expect(find.text('Crispy Chicken Tenders'), findsOneWidget);
    expect(find.text('Sin cebolla'), findsOneWidget);
    expect(find.text('Subtotal'), findsOneWidget);
    expect(find.text('IVA (19%)'), findsOneWidget);
    expect(find.text('TOTAL'), findsOneWidget);
    expect(find.text('\$19.04'), findsOneWidget);
    expect(find.text('Vaciar'), findsOneWidget);
    expect(find.text('Enviar a cocina'), findsOneWidget);
  });

  testWidgets('nota fixedBottom queda fuera del scroll (persistente)', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket(
          height: 300,
          items: const [
            TmTicketItem(title: 'A'),
            TmTicketItem(title: 'B'),
            TmTicketItem(title: 'C'),
            TmTicketItem(title: 'D'),
            TmTicketItem(title: 'E'),
          ],
          note: const TmNote(message: 'Nota general'),
        ),
      ),
    );

    expect(find.text('Nota general'), findsOneWidget);
    expect(find.ancestor(of: find.text('Nota general'), matching: find.byType(ListView)), findsNothing);
  });

  testWidgets('nota fixedTop aparece arriba de los ítems', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket(
          height: 400,
          notePosition: TmOrderTicketNotePosition.fixedTop,
          items: const [TmTicketItem(title: 'Item A')],
          note: const TmNote(message: 'Nota general'),
        ),
      ),
    );

    expect(find.ancestor(of: find.text('Nota general'), matching: find.byType(ListView)), findsNothing);
    expect(tester.getTopLeft(find.text('Nota general')).dy, lessThan(tester.getTopLeft(find.text('Item A')).dy));
  });

  testWidgets('nota scroll va dentro del ListView', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket(
          height: 400,
          notePosition: TmOrderTicketNotePosition.scroll,
          items: const [TmTicketItem(title: 'Item A')],
          note: const TmNote(message: 'Nota general'),
        ),
      ),
    );

    expect(find.ancestor(of: find.text('Nota general'), matching: find.byType(ListView)), findsOneWidget);
  });

  testWidgets('el resumen va dentro del scroll', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket(
          height: 400,
          items: const [TmTicketItem(title: 'Item A')],
          summary: const [TmTicketSummaryRow(label: 'Subtotal', value: '\$1')],
        ),
      ),
    );

    expect(find.ancestor(of: find.text('Subtotal'), matching: find.byType(ListView)), findsOneWidget);
  });

  testWidgets('itemSpacing separa los ítems', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket(
          height: 400,
          itemSpacing: 40,
          items: const [
            TmTicketItem(title: 'A'),
            TmTicketItem(title: 'B'),
            TmTicketItem(title: 'C'),
          ],
        ),
      ),
    );

    final spacings = tester.widgetList<SizedBox>(find.byType(SizedBox)).where((box) => box.height == 40);
    expect(spacings.length, 2);
  });

  testWidgets('cart: nota por ítem visible', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket(
          items: const [TmTicketItem(title: 'Burger', note: 'Sin tomate')],
        ),
      ),
    );

    expect(find.text('Sin tomate'), findsOneWidget);
  });

  testWidgets('kds: solo lectura, sin precios, un solo botón', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmOrderTicket.kds(
          title: 'Order# 2',
          height: 520,
          items: const [TmTicketItem(title: 'Fresh Lime', quantity: 1)],
          action: TmButton(label: 'Start Cooking', onPressed: _noop),
        ),
      ),
    );

    expect(find.text('Start Cooking'), findsOneWidget);
    expect(find.byType(TmQuantityInput), findsNothing);
    expect(find.text('TOTAL'), findsNothing);
    expect(find.text('Subtotal'), findsNothing);
  });

  testWidgets('estado vacío: muestra TmEmptyState y sin resumen', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmOrderTicket(
          height: 400,
          emptyTitle: 'Carrito vacío',
          summary: [TmTicketSummaryRow(label: 'Subtotal', value: '\$0')],
        ),
      ),
    );

    expect(find.byType(TmEmptyState), findsOneWidget);
    expect(find.text('Carrito vacío'), findsOneWidget);
    expect(find.text('Subtotal'), findsNothing);
  });

  testWidgets('header custom tiene prioridad', (tester) async {
    await tester.pumpWidget(_wrap(const TmOrderTicket(header: Text('HEADER CUSTOM'), items: [SizedBox.shrink()])));

    expect(find.text('HEADER CUSTOM'), findsOneWidget);
  });

  testWidgets('onEdit dispara y el footer custom tiene prioridad', (tester) async {
    var edited = false;

    await tester.pumpWidget(
      _wrap(
        TmOrderTicket(
          title: 'Order# 1',
          onEdit: () => edited = true,
          items: const [SizedBox.shrink()],
          footer: const Text('FOOTER CUSTOM'),
          actions: [TmButton(label: 'Acción', onPressed: _noop)],
        ),
      ),
    );

    expect(find.text('FOOTER CUSTOM'), findsOneWidget);
    expect(find.text('Acción'), findsNothing);

    await tester.tap(find.text('Editar'));
    await tester.pump();
    expect(edited, isTrue);
  });

  testWidgets('la fila de descuento usa el color success del tema', (tester) async {
    const customSuccess = Color(0xFF00AA55);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(success: customSuccess));

    await tester.pumpWidget(
      _wrap(
        const TmOrderTicket(
          items: [SizedBox.shrink()],
          summary: [TmTicketSummaryRow(label: 'Promo', value: '-\$3.15', variant: TmTicketSummaryRowVariant.discount)],
        ),
        theme: theme,
      ),
    );

    final text = tester.widget<Text>(find.text('-\$3.15'));
    expect(text.style?.color, customSuccess);
  });
}

void _noop() {}
