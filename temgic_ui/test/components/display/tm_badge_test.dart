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
  testWidgets('renderiza label e ícono', (tester) async {
    await tester.pumpWidget(_wrap(const TmBadge(label: 'Activo', variant: TmBadgeVariant.success, icon: Icons.check)));

    expect(find.text('Activo'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('dot no muestra texto', (tester) async {
    await tester.pumpWidget(_wrap(const TmBadge.dot(variant: TmBadgeVariant.error)));

    expect(find.byType(Text), findsNothing);

    final container = tester.widget<Container>(find.byType(Container).first);
    expect((container.decoration! as BoxDecoration).shape, BoxShape.circle);
  });

  testWidgets('solid usa el color de la variante', (tester) async {
    const customSuccess = Color(0xFF00AA00);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(success: customSuccess));

    await tester.pumpWidget(
      _wrap(
        const TmBadge(label: 'Activo', variant: TmBadgeVariant.success),
        theme: theme,
      ),
    );

    final container = tester.widget<Container>(find.byType(Container).first);
    expect((container.decoration! as BoxDecoration).color, customSuccess);
  });

  testWidgets('soft usa el fondo sutil', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmBadge(label: 'Activo', variant: TmBadgeVariant.success, style: TmBadgeStyle.soft)),
    );

    final container = tester.widget<Container>(find.byType(Container).first);
    expect((container.decoration! as BoxDecoration).color, TmColorScheme.light().successSubtle);
  });

  testWidgets('showDot muestra un punto de la variante', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmBadge(label: 'Activo', variant: TmBadgeVariant.success, style: TmBadgeStyle.soft, showDot: true)),
    );

    final colors = TmColorScheme.light();
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Container &&
            widget.decoration is BoxDecoration &&
            (widget.decoration! as BoxDecoration).color == colors.success,
      ),
      findsOneWidget,
    );
    expect(find.text('Activo'), findsOneWidget);
  });

  testWidgets('count con un dígito es circular', (tester) async {
    await tester.pumpWidget(_wrap(const TmBadge.count(label: '3')));

    final size = tester.getSize(find.byType(TmBadge));
    expect(size.width, size.height);
    expect(size.height, 20);
  });

  testWidgets('count con varios dígitos se expande', (tester) async {
    await tester.pumpWidget(_wrap(const TmBadge.count(label: '99+')));

    final size = tester.getSize(find.byType(TmBadge));
    expect(size.width, greaterThan(size.height));
  });

  testWidgets('count usa el color de la variante', (tester) async {
    const customError = Color(0xFFD32F2F);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(error: customError));

    await tester.pumpWidget(_wrap(const TmBadge.count(label: '3'), theme: theme));

    final container = tester.widget<Container>(find.byType(Container).first);
    expect((container.decoration! as BoxDecoration).color, customError);
  });
}
