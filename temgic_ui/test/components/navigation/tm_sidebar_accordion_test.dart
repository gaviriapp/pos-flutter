import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: SizedBox(height: 600, child: child)),
);

void _onToggle(String id) {}
void _onSelect(String id) {}

const _sections = [
  TmSidebarSection(
    id: 'catalog',
    title: 'Catálogo',
    icon: Icons.inventory_2_outlined,
    isOpen: true,
    items: [
      TmSidebarItem(id: 'categories', label: 'Categorías'),
      TmSidebarItem(id: 'products', label: 'Productos'),
    ],
  ),
  TmSidebarSection(
    id: 'reports',
    title: 'Reportes',
    icon: Icons.bar_chart_outlined,
    items: [TmSidebarItem(id: 'sales', label: 'Ventas')],
  ),
];

void main() {
  testWidgets('renderiza secciones y solo muestra el submenú abierto', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmSidebarAccordion(sections: _sections, onToggleSection: _onToggle, onSelectItem: _onSelect)),
    );

    expect(find.text('Catálogo'), findsOneWidget);
    expect(find.text('Reportes'), findsOneWidget);
    expect(find.text('Productos'), findsOneWidget);
    expect(find.text('Ventas'), findsNothing);
  });

  testWidgets('notifica el toggle de una sección', (tester) async {
    String? toggled;

    await tester.pumpWidget(
      _wrap(TmSidebarAccordion(sections: _sections, onToggleSection: (id) => toggled = id, onSelectItem: _onSelect)),
    );

    await tester.tap(find.text('Reportes'));
    expect(toggled, 'reports');
  });

  testWidgets('notifica la selección de un ítem', (tester) async {
    String? selected;

    await tester.pumpWidget(
      _wrap(TmSidebarAccordion(sections: _sections, onToggleSection: _onToggle, onSelectItem: (id) => selected = id)),
    );

    await tester.tap(find.text('Productos'));
    expect(selected, 'products');
  });

  testWidgets('aplica el fondo del ítem activo', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmSidebarAccordion(
          sections: _sections,
          activeItemId: 'products',
          onToggleSection: _onToggle,
          onSelectItem: _onSelect,
        ),
      ),
    );

    expect(
      find.descendant(
        of: find.byType(TmSidebarAccordion),
        matching: find.byWidgetPredicate(
          (widget) => widget is Material && widget.color == TmColorScheme.light().primarySubtle,
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('permite personalizar colores', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmSidebarAccordion(
          sections: _sections,
          activeItemId: 'products',
          sectionForegroundColor: Colors.green,
          activeItemBackgroundColor: Colors.amber,
          onToggleSection: _onToggle,
          onSelectItem: _onSelect,
        ),
      ),
    );

    final sectionIcon = tester.widget<Icon>(find.byIcon(Icons.inventory_2_outlined));
    expect(sectionIcon.color, Colors.green);

    expect(
      find.descendant(
        of: find.byType(TmSidebarAccordion),
        matching: find.byWidgetPredicate((widget) => widget is Material && widget.color == Colors.amber),
      ),
      findsOneWidget,
    );
  });

  testWidgets('un ítem deshabilitado no dispara la selección', (tester) async {
    String? selected;

    await tester.pumpWidget(
      _wrap(
        TmSidebarAccordion(
          sections: const [
            TmSidebarSection(
              id: 'catalog',
              title: 'Catálogo',
              isOpen: true,
              items: [TmSidebarItem(id: 'products', label: 'Productos', enabled: false)],
            ),
          ],
          onToggleSection: _onToggle,
          onSelectItem: (id) => selected = id,
        ),
      ),
    );

    await tester.tap(find.text('Productos'));
    expect(selected, isNull);
  });

  testWidgets('una sección deshabilitada no dispara el toggle', (tester) async {
    String? toggled;

    await tester.pumpWidget(
      _wrap(
        TmSidebarAccordion(
          sections: const [
            TmSidebarSection(
              id: 'catalog',
              title: 'Catálogo',
              enabled: false,
              items: [TmSidebarItem(id: 'products', label: 'Productos')],
            ),
          ],
          onToggleSection: (id) => toggled = id,
          onSelectItem: _onSelect,
        ),
      ),
    );

    await tester.tap(find.text('Catálogo'));
    expect(toggled, isNull);
  });
}
