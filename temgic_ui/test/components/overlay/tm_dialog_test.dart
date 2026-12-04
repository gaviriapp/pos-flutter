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
  testWidgets('show renderiza título, contenido y acciones', (tester) async {
    await tester.pumpWidget(
      _host((context) async {
        await TmDialog.show(
          context,
          title: 'Detalle',
          content: const Text('Contenido'),
          actions: [TmButton(label: 'Cerrar', onPressed: () => Navigator.of(context).pop())],
        );
      }),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    expect(find.text('Detalle'), findsOneWidget);
    expect(find.text('Contenido'), findsOneWidget);
    expect(find.text('Cerrar'), findsOneWidget);
  });

  testWidgets('confirm devuelve true al confirmar', (tester) async {
    bool? result;

    await tester.pumpWidget(
      _host((context) async {
        result = await TmDialog.confirm(
          context,
          title: 'Eliminar tienda',
          message: 'Esta acción no se puede deshacer.',
          confirmLabel: 'Eliminar',
          danger: true,
        );
      }),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    expect(find.text('Eliminar tienda'), findsOneWidget);
    expect(find.text('Esta acción no se puede deshacer.'), findsOneWidget);

    await tester.tap(find.text('Eliminar'));
    await tester.pumpAndSettle();

    expect(result, isTrue);
  });

  testWidgets('confirm devuelve false al cancelar', (tester) async {
    bool? result;

    await tester.pumpWidget(
      _host((context) async {
        result = await TmDialog.confirm(context, title: 'Guardar cambios');
      }),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();

    expect(result, isFalse);
  });

  testWidgets('danger usa el color de error del tema', (tester) async {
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
                  TmDialog.confirm(context, title: 'Eliminar', danger: true);
                },
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();

    final button = tester.widget<ElevatedButton>(
      find.descendant(of: find.byType(AlertDialog), matching: find.byType(ElevatedButton)),
    );
    expect(button.style?.backgroundColor?.resolve(<WidgetState>{}), customError);
  });
}
