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
  testWidgets('renderiza título y valor', (tester) async {
    await tester.pumpWidget(_wrap(const TmMetricCard(title: 'Base inicial', value: '\$ 100.000')));

    expect(find.text('Base inicial'), findsOneWidget);
    expect(find.text('\$ 100.000'), findsOneWidget);

    final valueStyle = tester.widget<Text>(find.text('\$ 100.000')).style!;
    expect(valueStyle.fontSize, 24);
  });

  testWidgets('la burbuja del icono no tiene sombra ni borde', (tester) async {
    await tester.pumpWidget(_wrap(const TmMetricCard(title: 'Base inicial', value: '\$ 100.000')));

    final bubble = tester.widget<Container>(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).shape == BoxShape.circle,
      ),
    );
    final decoration = bubble.decoration! as BoxDecoration;

    expect(decoration.boxShadow, isNull);
    expect(decoration.border, isNull);
  });

  testWidgets('respeta el ancho fijo', (tester) async {
    await tester.pumpWidget(_wrap(const TmMetricCard(title: 'Base inicial', value: '\$ 100.000', width: 200)));

    expect(tester.getSize(find.byType(TmMetricCard)).width, 200);
    expect(tester.getSize(find.byType(Ink)).width, 200);
  });

  testWidgets('el contenido queda dentro de la tarjeta y el círculo centrado en su borde', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmMetricCard(
          title: 'Base inicial',
          value: '\$ 100.000',
          iconAsset: 'assets/images/cash_register.webp',
          width: 200,
        ),
      ),
    );

    final bubbleFinder = find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.decoration is BoxDecoration &&
          (widget.decoration! as BoxDecoration).shape == BoxShape.circle,
    );
    final bubbleRect = tester.getRect(bubbleFinder);
    final inkRect = tester.getRect(find.byType(Ink));
    final imageRect = tester.getRect(find.byType(Image));
    final titleRect = tester.getRect(find.text('Base inicial'));

    expect(bubbleRect.width, 72);
    expect(imageRect.width, 46);
    expect(bubbleRect.center.dy, closeTo(inkRect.top, 0.5));
    expect(titleRect.top - inkRect.top, closeTo(24, 0.5));
    expect(titleRect.top - imageRect.bottom, inInclusiveRange(0, 4));
  });

  testWidgets('la variante light usa fondo claro y valor primario sin borde', (tester) async {
    const customPrimary = Color(0xFF80132A);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(primary: customPrimary));

    await tester.pumpWidget(
      _wrap(
        const TmMetricCard(title: 'Base inicial', value: '\$ 100.000'),
        theme: theme,
      ),
    );

    final decoration = tester.widget<Ink>(find.byType(Ink)).decoration! as BoxDecoration;
    final valueStyle = tester.widget<Text>(find.text('\$ 100.000')).style!;

    expect(decoration.color, TmColorScheme.light().background);
    expect(decoration.border, isNull);
    expect(valueStyle.color, customPrimary);
  });

  testWidgets('la variante primary usa el color primario y texto onPrimary', (tester) async {
    const customPrimary = Color(0xFF80132A);
    const customOnPrimary = Color(0xFFFFFFFF);
    final theme = TmTheme.light(
      colors: TmColorScheme.light().copyWith(primary: customPrimary, onPrimary: customOnPrimary),
    );

    await tester.pumpWidget(
      _wrap(
        const TmMetricCard(title: 'Total vendido', value: '\$ 270.000', variant: TmMetricCardVariant.primary),
        theme: theme,
      ),
    );

    final decoration = tester.widget<Ink>(find.byType(Ink)).decoration! as BoxDecoration;
    final titleStyle = tester.widget<Text>(find.text('Total vendido')).style!;
    final valueStyle = tester.widget<Text>(find.text('\$ 270.000')).style!;

    expect(decoration.color, customPrimary);
    expect(titleStyle.color, customOnPrimary);
    expect(valueStyle.color, customOnPrimary);
  });

  testWidgets('onTap dispara el callback', (tester) async {
    var taps = 0;

    await tester.pumpWidget(_wrap(TmMetricCard(title: 'Base inicial', value: '\$ 100.000', onTap: () => taps++)));

    await tester.tap(find.byType(TmMetricCard));
    expect(taps, 1);
  });

  testWidgets('con iconAsset muestra una imagen', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmMetricCard(title: 'Base inicial', value: '\$ 100.000', iconAsset: 'assets/images/cash_register.webp'),
      ),
    );

    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('el widget icon tiene prioridad sobre iconAsset', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmMetricCard(
          title: 'Base inicial',
          value: '\$ 100.000',
          icon: Icon(Icons.star_outline),
          iconAsset: 'assets/images/cash_register.webp',
        ),
      ),
    );

    expect(find.byIcon(Icons.star_outline), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });
}
