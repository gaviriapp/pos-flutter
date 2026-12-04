import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('notifica la selección', (tester) async {
    bool? selected;

    await tester.pumpWidget(
      _wrap(TmFilterChip(label: 'Disponibles', selected: false, onSelected: (value) => selected = value)),
    );

    await tester.tap(find.text('Disponibles'));
    expect(selected, isTrue);
  });

  testWidgets('notifica la eliminación', (tester) async {
    var deleted = false;

    await tester.pumpWidget(_wrap(TmFilterChip(label: 'Ofertas', onSelected: (_) {}, onDeleted: () => deleted = true)));

    final deleteIcon = find.byWidgetPredicate(
      (widget) => widget is Icon && (widget.icon == Icons.cancel || widget.icon == Icons.clear),
    );

    await tester.tap(deleteIcon);
    expect(deleted, isTrue);
  });

  testWidgets('deshabilitado no dispara', (tester) async {
    bool? selected;

    await tester.pumpWidget(
      _wrap(TmFilterChip(label: 'Nuevos', enabled: false, onSelected: (value) => selected = value)),
    );

    await tester.tap(find.text('Nuevos'));
    expect(selected, isNull);
  });
}
