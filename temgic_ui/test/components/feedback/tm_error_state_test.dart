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
  testWidgets('renderiza título, descripción y reintento', (tester) async {
    var retried = 0;

    await tester.pumpWidget(
      _wrap(
        TmErrorState(
          title: 'No pudimos cargar los datos',
          description: 'Revisa tu conexión e intenta de nuevo.',
          onRetry: () => retried++,
        ),
      ),
    );

    expect(find.text('No pudimos cargar los datos'), findsOneWidget);
    expect(find.text('Revisa tu conexión e intenta de nuevo.'), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);

    await tester.tap(find.text('Reintentar'));
    expect(retried, 1);
  });

  testWidgets('sin onRetry no muestra acción', (tester) async {
    await tester.pumpWidget(_wrap(const TmErrorState(title: 'Algo salió mal')));

    expect(find.byType(TmButton), findsNothing);
  });

  testWidgets('usa el color de error del tema', (tester) async {
    const customError = Color(0xFFD32F2F);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(error: customError));

    await tester.pumpWidget(_wrap(const TmErrorState(title: 'Error'), theme: theme));

    final icon = tester.widget<Icon>(find.byIcon(Icons.error_outline));
    expect(icon.color, customError);
  });
}
