import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

const _items = [
  TmNavigationItem(label: 'Inicio', icon: Icons.home_outlined),
  TmNavigationItem(label: 'Pedidos', icon: Icons.receipt_long_outlined),
  TmNavigationItem(label: 'Ajustes', icon: Icons.settings_outlined, enabled: false),
];

void main() {
  testWidgets('renderiza items y notifica la selección', (tester) async {
    int? selected;

    await tester.pumpWidget(_wrap(TmSidebar(items: _items, onSelect: (index) => selected = index)));

    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Pedidos'), findsOneWidget);

    await tester.tap(find.text('Pedidos'));
    expect(selected, 1);
  });

  testWidgets('colapsado muestra tooltips en lugar de labels', (tester) async {
    await tester.pumpWidget(_wrap(TmSidebar(items: _items, collapsed: true, onSelect: (_) {})));

    expect(find.text('Inicio'), findsNothing);
    expect(find.byType(Tooltip), findsNWidgets(_items.length));
  });

  testWidgets('el seleccionado usa primarySubtle', (tester) async {
    await tester.pumpWidget(_wrap(TmSidebar(items: _items, selectedIndex: 0, onSelect: (_) {})));

    expect(
      find.descendant(
        of: find.byType(TmSidebar),
        matching: find.byWidgetPredicate(
          (widget) => widget is Material && widget.color == TmColorScheme.light().primarySubtle,
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('muestra el badge del contador', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmSidebar(
          items: const [TmNavigationItem(label: 'Pedidos', icon: Icons.receipt_long_outlined, badge: '3')],
          onSelect: (_) {},
        ),
      ),
    );

    expect(find.byType(TmBadge), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('el item deshabilitado no dispara', (tester) async {
    int? selected;

    await tester.pumpWidget(_wrap(TmSidebar(items: _items, onSelect: (index) => selected = index)));

    await tester.tap(find.text('Ajustes'));
    expect(selected, isNull);
  });
}
