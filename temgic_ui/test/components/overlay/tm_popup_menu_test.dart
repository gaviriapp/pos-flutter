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
  testWidgets('abre el menú y selecciona un ítem', (tester) async {
    String? selected;

    await tester.pumpWidget(
      _wrap(
        TmPopupMenuButton<String>(
          onSelected: (value) => selected = value,
          items: const [
            TmMenuItem(value: 'edit', label: 'Editar', icon: Icons.edit_outlined),
            TmMenuItem(value: 'delete', label: 'Eliminar', icon: Icons.delete_outline, danger: true),
          ],
          child: TmIconButton(icon: Icons.more_vert, onPressed: () {}),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();

    expect(find.text('Editar'), findsOneWidget);
    expect(find.text('Eliminar'), findsOneWidget);

    await tester.tap(find.text('Editar'));
    await tester.pumpAndSettle();

    expect(selected, 'edit');
  });

  testWidgets('el ítem danger usa el color de error', (tester) async {
    const customError = Color(0xFFD32F2F);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(error: customError));

    await tester.pumpWidget(
      _wrap(
        TmPopupMenuButton<String>(
          items: const [TmMenuItem(value: 'delete', label: 'Eliminar', danger: true)],
          child: TmIconButton(icon: Icons.more_vert, onPressed: () {}),
        ),
        theme: theme,
      ),
    );

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();

    final text = tester.widget<Text>(find.text('Eliminar'));
    expect(text.style?.color, customError);
  });

  testWidgets('el ítem deshabilitado no se puede seleccionar', (tester) async {
    String? selected;

    await tester.pumpWidget(
      _wrap(
        TmPopupMenuButton<String>(
          onSelected: (value) => selected = value,
          items: const [TmMenuItem(value: 'off', label: 'Deshabilitada', enabled: false)],
          child: TmIconButton(icon: Icons.more_vert, onPressed: () {}),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Deshabilitada'));
    await tester.pumpAndSettle();

    expect(selected, isNull);
  });
}
