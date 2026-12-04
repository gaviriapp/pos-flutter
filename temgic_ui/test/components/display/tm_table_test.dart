import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(
      body: Center(child: SizedBox(width: 420, child: child)),
    ),
  );
}

void main() {
  testWidgets('onRowTap se dispara al tocar cualquier celda de la fila', (tester) async {
    var tappedIndex = -1;

    await tester.pumpWidget(
      _wrap(
        TmTable(
          columns: const [
            TmTableColumn(label: 'Venta', flex: 2),
            TmTableColumn(label: 'Total', flex: 2),
          ],
          rows: const [
            TmTableRow(cells: [Text('A'), Text('10')]),
            TmTableRow(cells: [Text('B'), Text('20')]),
          ],
          onRowTap: (index) => tappedIndex = index,
        ),
      ),
    );

    await tester.tap(find.text('20'));
    expect(tappedIndex, 1);

    await tester.tap(find.text('A'));
    expect(tappedIndex, 0);
  });

  testWidgets('la fila seleccionada usa el color configurado', (tester) async {
    const selectedColor = Color(0xFFFF0000);

    await tester.pumpWidget(
      _wrap(
        TmTable(
          columns: const [
            TmTableColumn(label: 'Venta'),
            TmTableColumn(label: 'Total'),
          ],
          rows: const [
            TmTableRow(cells: [Text('A'), Text('10')]),
            TmTableRow(cells: [Text('B'), Text('20')]),
          ],
          selectedRowIndex: 1,
          selectedRowColor: selectedColor,
        ),
      ),
    );

    expect(find.byWidgetPredicate((widget) => widget is Material && widget.color == selectedColor), findsOneWidget);
  });

  testWidgets('la fila seleccionada usa primarySubtle por defecto', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmTable(
          columns: const [
            TmTableColumn(label: 'Venta'),
            TmTableColumn(label: 'Total'),
          ],
          rows: const [
            TmTableRow(cells: [Text('A'), Text('10')]),
            TmTableRow(cells: [Text('B'), Text('20')]),
          ],
          selectedRowIndex: 0,
        ),
      ),
    );

    final colors = TmColorScheme.light();
    expect(
      find.byWidgetPredicate((widget) => widget is Material && widget.color == colors.primarySubtle),
      findsOneWidget,
    );
  });

  testWidgets('la fila seleccionada puede mostrar borde izquierdo', (tester) async {
    const borderColor = Color(0xFF00FF00);

    await tester.pumpWidget(
      _wrap(
        TmTable(
          columns: const [
            TmTableColumn(label: 'Venta'),
            TmTableColumn(label: 'Total'),
          ],
          rows: const [
            TmTableRow(cells: [Text('A'), Text('10')]),
          ],
          selectedRowIndex: 0,
          selectedRowBorderColor: borderColor,
        ),
      ),
    );

    final rowContainer = tester.widgetList<Container>(find.byType(Container)).firstWhere((container) {
      final decoration = container.decoration;
      if (decoration is! BoxDecoration) {
        return false;
      }
      final border = decoration.border;
      return border is Border && border.left.color == borderColor && border.left.width == 3;
    });

    expect(rowContainer, isNotNull);
  });
}
