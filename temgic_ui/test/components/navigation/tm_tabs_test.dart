import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

const _items = [
  TmNavigationItem(label: 'Resumen'),
  TmNavigationItem(label: 'Historial'),
  TmNavigationItem(label: 'Ajustes', enabled: false),
];

void main() {
  testWidgets('renderiza tabs y notifica el cambio', (tester) async {
    int? changed;

    await tester.pumpWidget(_wrap(TmTabs(items: _items, onChanged: (index) => changed = index)));

    expect(find.text('Resumen'), findsOneWidget);
    expect(find.text('Historial'), findsOneWidget);

    await tester.tap(find.text('Historial'));
    expect(changed, 1);
  });

  testWidgets('el tab deshabilitado no dispara', (tester) async {
    int? changed;

    await tester.pumpWidget(_wrap(TmTabs(items: _items, onChanged: (index) => changed = index)));

    await tester.tap(find.text('Ajustes'));
    expect(changed, isNull);
  });

  testWidgets('muestra el badge del contador', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmTabs(
          items: const [TmNavigationItem(label: 'Pedidos', badge: '3')],
          onChanged: (_) {},
        ),
      ),
    );

    expect(find.byType(TmBadge), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('expone preferredSize de 48', (tester) async {
    const tabs = TmTabs(items: _items);

    expect(tabs.preferredSize, const Size.fromHeight(48));
  });

  testWidgets('el seleccionado usa el color primario', (tester) async {
    await tester.pumpWidget(_wrap(TmTabs(items: _items, selectedIndex: 1, onChanged: (_) {})));

    final selected = tester.widget<Text>(find.text('Historial'));
    expect(selected.style?.color, TmColorScheme.light().textPrimary);

    final unselected = tester.widget<Text>(find.text('Resumen'));
    expect(unselected.style?.color, TmColorScheme.light().textSecondary);
  });
}
