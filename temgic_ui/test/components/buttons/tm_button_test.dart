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
  testWidgets('renderiza el label y dispara onPressed', (tester) async {
    var tapped = 0;

    await tester.pumpWidget(_wrap(TmButton(label: 'Guardar', onPressed: () => tapped++)));

    expect(find.text('Guardar'), findsOneWidget);

    await tester.tap(find.byType(TmButton));
    expect(tapped, 1);
  });

  testWidgets('onPressed null deja el botón deshabilitado', (tester) async {
    await tester.pumpWidget(_wrap(const TmButton(label: 'Guardar', onPressed: null)));

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('loading muestra spinner y bloquea el tap', (tester) async {
    var tapped = 0;

    await tester.pumpWidget(_wrap(TmButton(label: 'Guardar', loading: true, onPressed: () => tapped++)));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.tap(find.byType(TmButton));
    expect(tapped, 0);
  });

  testWidgets('loading conserva el tamaño del botón', (tester) async {
    await tester.pumpWidget(_wrap(TmButton(label: 'Guardar', onPressed: () {})));
    final normalSize = tester.getSize(find.byType(TmButton));

    await tester.pumpWidget(_wrap(TmButton(label: 'Guardar', loading: true, onPressed: () {})));
    final loadingSize = tester.getSize(find.byType(TmButton));

    expect(loadingSize, normalSize);
  });

  testWidgets('usa los colores de la variante desde el tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    const customError = Color(0xFFD32F2F);
    final theme = TmTheme.light(
      colors: TmColorScheme.light().copyWith(primary: customPrimary, error: customError),
    );

    await tester.pumpWidget(
      _wrap(
        TmButton(label: 'Primary', onPressed: () {}),
        theme: theme,
      ),
    );
    final primaryButton = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(primaryButton.style?.backgroundColor?.resolve(<WidgetState>{}), customPrimary);

    await tester.pumpWidget(
      _wrap(
        TmButton(label: 'Danger', variant: TmButtonVariant.danger, onPressed: () {}),
        theme: theme,
      ),
    );
    final dangerButton = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(dangerButton.style?.backgroundColor?.resolve(<WidgetState>{}), customError);
  });

  testWidgets('outlined usa OutlinedButton y ghost usa TextButton', (tester) async {
    await tester.pumpWidget(_wrap(TmButton(label: 'Outlined', variant: TmButtonVariant.outlined, onPressed: () {})));
    expect(find.byType(OutlinedButton), findsOneWidget);

    await tester.pumpWidget(_wrap(TmButton(label: 'Ghost', variant: TmButtonVariant.ghost, onPressed: () {})));
    expect(find.byType(TextButton), findsOneWidget);
  });

  testWidgets('los tamaños aplican la altura', (tester) async {
    await tester.pumpWidget(_wrap(TmButton(label: 'Small', size: TmButtonSize.small, onPressed: () {})));
    expect(tester.getSize(find.byType(TmButton)).height, TmSizes.controlSm);

    await tester.pumpWidget(_wrap(TmButton(label: 'Large', size: TmButtonSize.large, onPressed: () {})));
    expect(tester.getSize(find.byType(TmButton)).height, TmSizes.controlLg);
  });

  testWidgets('renderiza prefix y suffix icons', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmButton(
          label: 'Con íconos',
          prefixIcon: const Icon(Icons.add),
          suffixIcon: const Icon(Icons.arrow_forward),
          onPressed: () {},
        ),
      ),
    );

    expect(find.byIcon(Icons.add), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
  });

  testWidgets('aplica el borderRadius personalizado', (tester) async {
    await tester.pumpWidget(
      _wrap(TmButton(label: 'Píldora', size: TmButtonSize.small, borderRadius: TmRadius.full, onPressed: () {})),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    final shape = button.style?.shape?.resolve(<WidgetState>{}) as RoundedRectangleBorder;
    final radius = shape.borderRadius as BorderRadius;

    expect(radius.topLeft.x, TmRadius.full);
  });
}
