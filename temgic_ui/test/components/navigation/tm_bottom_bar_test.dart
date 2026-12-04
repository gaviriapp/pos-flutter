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
  testWidgets('renderiza labels y notifica el tap', (tester) async {
    int? tapped;

    await tester.pumpWidget(_wrap(TmBottomBar(items: _items, selectedIndex: 0, onTap: (index) => tapped = index)));

    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Pedidos'), findsOneWidget);

    await tester.tap(find.text('Pedidos'));
    expect(tapped, 1);
  });

  testWidgets('la selección es controlada por selectedIndex', (tester) async {
    await tester.pumpWidget(_wrap(TmBottomBar(items: _items, selectedIndex: 0, onTap: (_) {})));

    final first = tester.widget<Text>(find.text('Inicio'));
    expect(first.style?.color, TmColorScheme.light().primary);

    await tester.pumpWidget(_wrap(TmBottomBar(items: _items, selectedIndex: 1, onTap: (_) {})));

    final second = tester.widget<Text>(find.text('Pedidos'));
    expect(second.style?.color, TmColorScheme.light().primary);
  });

  testWidgets('el item deshabilitado no dispara', (tester) async {
    int? tapped;

    await tester.pumpWidget(_wrap(TmBottomBar(items: _items, selectedIndex: 0, onTap: (index) => tapped = index)));

    await tester.tap(find.text('Ajustes'));
    expect(tapped, isNull);
  });
}
