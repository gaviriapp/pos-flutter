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
  testWidgets('renderiza el icono y dispara onPressed', (tester) async {
    var tapped = 0;

    await tester.pumpWidget(_wrap(TmIconButton(icon: Icons.add, onPressed: () => tapped++)));

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(find.byType(TmIconButton));
    expect(tapped, 1);
  });

  testWidgets('onPressed null deja el botón deshabilitado', (tester) async {
    await tester.pumpWidget(_wrap(const TmIconButton(icon: Icons.add, onPressed: null)));

    final button = tester.widget<TextButton>(find.byType(TextButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('loading muestra spinner y bloquea el tap', (tester) async {
    var tapped = 0;

    await tester.pumpWidget(_wrap(TmIconButton(icon: Icons.add, loading: true, onPressed: () => tapped++)));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.tap(find.byType(TmIconButton));
    expect(tapped, 0);
  });

  testWidgets('es cuadrado y del tamaño indicado', (tester) async {
    await tester.pumpWidget(_wrap(TmIconButton(icon: Icons.add, size: TmButtonSize.large, onPressed: () {})));

    final size = tester.getSize(find.byType(TmIconButton));
    expect(size.width, TmSizes.controlLg);
    expect(size.height, TmSizes.controlLg);
  });

  testWidgets('usa forma circular', (tester) async {
    await tester.pumpWidget(_wrap(TmIconButton(icon: Icons.add, onPressed: () {})));

    final button = tester.widget<TextButton>(find.byType(TextButton));
    final shape = button.style?.shape?.resolve(<WidgetState>{});

    expect(shape, isA<CircleBorder>());
  });

  testWidgets('renderiza tooltip', (tester) async {
    await tester.pumpWidget(_wrap(TmIconButton(icon: Icons.add, tooltip: 'Agregar', onPressed: () {})));

    final tooltip = tester.widget<Tooltip>(find.byType(Tooltip));
    expect(tooltip.message, 'Agregar');
  });

  testWidgets('usa el color de la variante desde el tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(primary: customPrimary));

    await tester.pumpWidget(
      _wrap(
        TmIconButton(icon: Icons.add, variant: TmButtonVariant.primary, onPressed: () {}),
        theme: theme,
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.style?.backgroundColor?.resolve(<WidgetState>{}), customPrimary);
  });
}
