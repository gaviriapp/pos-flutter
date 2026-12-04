import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    home: Scaffold(body: child),
  );
}

void main() {
  testWidgets('renderiza mensaje y título', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmBanner(title: 'Atención', message: 'Tu sesión expira en 5 minutos.', variant: TmBannerVariant.warning),
      ),
    );

    expect(find.text('Atención'), findsOneWidget);
    expect(find.text('Tu sesión expira en 5 minutos.'), findsOneWidget);
    expect(find.byIcon(Icons.warning_amber_outlined), findsOneWidget);
  });

  testWidgets('acción y dismiss disparan sus callbacks', (tester) async {
    var action = 0;
    var dismissed = 0;

    await tester.pumpWidget(
      _wrap(
        TmBanner(message: 'Mensaje', actionLabel: 'Renovar', onAction: () => action++, onDismiss: () => dismissed++),
      ),
    );

    await tester.tap(find.text('Renovar'));
    expect(action, 1);

    await tester.tap(find.byIcon(Icons.close));
    expect(dismissed, 1);
  });

  testWidgets('contained usa tarjeta redondeada y acción personalizada', (tester) async {
    var action = 0;

    await tester.pumpWidget(
      _wrap(
        TmBanner(
          message: 'Hay una factura con error de validación.',
          variant: TmBannerVariant.warning,
          style: TmBannerStyle.contained,
          action: TmButton(
            label: 'Ver documentos',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            onPressed: () => action++,
          ),
        ),
      ),
    );

    final container = tester.widget<Container>(find.byType(Container).first);
    final decoration = container.decoration! as BoxDecoration;

    expect(decoration.borderRadius, BorderRadius.circular(TmRadius.md));
    expect(decoration.border, isA<Border>());

    await tester.tap(find.text('Ver documentos'));
    expect(action, 1);
  });

  testWidgets('usa el fondo de la variante', (tester) async {
    await tester.pumpWidget(_wrap(const TmBanner(message: 'Guardado', variant: TmBannerVariant.success)));

    final container = tester.widget<Container>(find.byType(Container).first);
    expect((container.decoration! as BoxDecoration).color, TmColorScheme.light().successSubtle);
  });
}
