import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('full muestra números y cambia de página', (tester) async {
    int? changed;

    await tester.pumpWidget(_wrap(TmPagination(page: 1, totalPages: 10, onPageChanged: (page) => changed = page)));

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('2'));
    expect(changed, 2);
  });

  testWidgets('solidSelected resalta la página activa con primary', (tester) async {
    await tester.pumpWidget(_wrap(TmPagination(page: 1, totalPages: 3, solidSelected: true)));

    final colors = TmColorScheme.light();
    expect(find.byWidgetPredicate((widget) => widget is Material && widget.color == colors.primary), findsOneWidget);
  });

  testWidgets('full muestra ellipsis con muchas páginas', (tester) async {
    await tester.pumpWidget(_wrap(TmPagination(page: 5, totalPages: 20, onPageChanged: (_) {})));

    expect(find.text('…'), findsNWidgets(2));
  });

  testWidgets('compact muestra el contador', (tester) async {
    int? changed;

    await tester.pumpWidget(
      _wrap(
        TmPagination(
          page: 1,
          totalPages: 10,
          variant: TmPaginationVariant.compact,
          onPageChanged: (page) => changed = page,
        ),
      ),
    );

    expect(find.text('1 de 10'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.chevron_right));
    expect(changed, 2);
  });

  testWidgets('deshabilita prev en la primera y next en la última', (tester) async {
    await tester.pumpWidget(_wrap(TmPagination(page: 1, totalPages: 5, onPageChanged: (_) {})));

    TextButton buttonWith(IconData icon) {
      return tester.widget<TextButton>(find.ancestor(of: find.byIcon(icon), matching: find.byType(TextButton)));
    }

    expect(buttonWith(Icons.chevron_left).onPressed, isNull);
    expect(buttonWith(Icons.chevron_right).onPressed, isNotNull);

    await tester.pumpWidget(_wrap(TmPagination(page: 5, totalPages: 5, onPageChanged: (_) {})));

    expect(buttonWith(Icons.chevron_left).onPressed, isNotNull);
    expect(buttonWith(Icons.chevron_right).onPressed, isNull);
  });

  testWidgets('no renderiza con una sola página', (tester) async {
    await tester.pumpWidget(_wrap(TmPagination(page: 1, totalPages: 1, onPageChanged: (_) {})));

    expect(find.text('1'), findsNothing);
    expect(find.byIcon(Icons.chevron_left), findsNothing);
  });
}
