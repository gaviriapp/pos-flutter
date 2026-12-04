import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _host(Future<void> Function(BuildContext context) onPressed) {
  return MaterialApp(
    home: Scaffold(
      body: Builder(
        builder: (context) => Center(
          child: TmButton(label: 'Abrir', onPressed: () => onPressed(context)),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('show renderiza título y child, y devuelve el valor', (tester) async {
    String? result;

    await tester.pumpWidget(
      _host((context) async {
        result = await TmBottomSheet.show<String>(
          context,
          title: 'Ciudades',
          child: Builder(
            builder: (sheetContext) =>
                TmButton(label: 'Elegir', onPressed: () => Navigator.of(sheetContext).pop('med')),
          ),
        );
      }),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    expect(find.text('Ciudades'), findsOneWidget);
    expect(find.text('Elegir'), findsOneWidget);

    await tester.tap(find.text('Elegir'));
    await tester.pumpAndSettle();

    expect(result, 'med');
  });

  testWidgets('actions devuelve el valor seleccionado', (tester) async {
    String? result;

    await tester.pumpWidget(
      _host((context) async {
        result = await TmBottomSheet.actions<String>(
          context,
          title: 'Acciones',
          actions: const [
            TmSheetAction(value: 'edit', label: 'Editar'),
            TmSheetAction(value: 'delete', label: 'Eliminar', danger: true),
            TmSheetAction(value: 'off', label: 'Deshabilitada', enabled: false),
          ],
        );
      }),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    expect(find.text('Editar'), findsOneWidget);
    expect(find.text('Eliminar'), findsOneWidget);

    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();

    expect(result, 'delete');
  });

  testWidgets('la acción danger usa el color de error', (tester) async {
    const customError = Color(0xFFD32F2F);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(error: customError));

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: TmButton(
                label: 'Abrir',
                onPressed: () {
                  TmBottomSheet.actions<String>(
                    context,
                    title: 'Acciones',
                    actions: const [TmSheetAction(value: 'delete', label: 'Eliminar', danger: true)],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    final text = tester.widget<Text>(find.text('Eliminar'));
    expect(text.style?.color, customError);
  });
}
