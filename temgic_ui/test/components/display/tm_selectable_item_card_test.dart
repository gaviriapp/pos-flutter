import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    home: Scaffold(
      body: Center(child: SizedBox(width: 240, child: child)),
    ),
  );
}

List<AnimatedContainer> _animatedContainers(WidgetTester tester) {
  return tester
      .widgetList<AnimatedContainer>(
        find.descendant(of: find.byType(TmSelectableItemCard), matching: find.byType(AnimatedContainer)),
      )
      .toList();
}

BoxDecoration _cardDecoration(WidgetTester tester) {
  return _animatedContainers(tester)
      .map((container) => container.decoration)
      .whereType<BoxDecoration>()
      .firstWhere((decoration) => decoration.boxShadow != null);
}

AnimatedContainer _statusBar(WidgetTester tester) {
  return _animatedContainers(tester).firstWhere((container) {
    final width = container.constraints?.maxWidth;
    return width == 4 || width == 0;
  });
}

TextStyle _titleStyle(WidgetTester tester, String title) {
  final finder = find.ancestor(of: find.text(title), matching: find.byType(AnimatedDefaultTextStyle));
  return tester.widget<AnimatedDefaultTextStyle>(finder.first).style;
}

void main() {
  testWidgets('renderiza título y recurso visual', (tester) async {
    await tester.pumpWidget(_wrap(const TmSelectableItemCard(title: 'Bebidas', icon: Icon(Icons.local_cafe_outlined))));

    expect(find.text('Bebidas'), findsOneWidget);
    expect(find.byIcon(Icons.local_cafe_outlined), findsOneWidget);
  });

  testWidgets('seleccionado usa fondo activo, barra y texto en negrita', (tester) async {
    await tester.pumpWidget(_wrap(const TmSelectableItemCard(title: 'Postres', isSelected: true)));

    final colors = TmColorScheme.light();
    expect(_cardDecoration(tester).color, colors.primarySubtle);
    expect(_titleStyle(tester, 'Postres').color, colors.primary);
    expect(_titleStyle(tester, 'Postres').fontWeight, TmFontWeights.bold);
    expect(_statusBar(tester).constraints?.maxWidth, 4);
  });

  testWidgets('inactivo no muestra barra y usa el texto estándar', (tester) async {
    await tester.pumpWidget(_wrap(const TmSelectableItemCard(title: 'Entradas')));

    final colors = TmColorScheme.light();
    expect(_cardDecoration(tester).color, colors.surfaceVariant);
    expect(_titleStyle(tester, 'Entradas').color, colors.textPrimary);
    expect(_titleStyle(tester, 'Entradas').fontWeight, TmFontWeights.medium);
    expect(_statusBar(tester).constraints?.maxWidth, 0);
  });

  testWidgets('dense usa dimensiones y tipografía compactas', (tester) async {
    await tester.pumpWidget(_wrap(const TmSelectableItemCard(title: 'Bebidas', isSelected: true, dense: true)));

    expect(tester.getSize(find.byType(TmSelectableItemCard)).height, 56);
    expect(_titleStyle(tester, 'Bebidas').fontSize, 14);
    expect(_cardDecoration(tester).borderRadius, BorderRadius.circular(TmRadius.md));
    expect(_statusBar(tester).constraints?.maxWidth, 4);
  });

  testWidgets('onTap dispara el callback', (tester) async {
    var taps = 0;

    await tester.pumpWidget(_wrap(TmSelectableItemCard(title: 'Todos', onTap: () => taps++)));

    await tester.tap(find.byType(TmSelectableItemCard));
    await tester.pumpAndSettle();

    expect(taps, 1);
  });

  testWidgets('sin onTap no es interactivo ni enfocable', (tester) async {
    await tester.pumpWidget(_wrap(const TmSelectableItemCard(title: 'Sin acción')));

    final inkWell = tester.widget<InkWell>(find.byType(InkWell));
    expect(inkWell.onTap, isNull);
    expect(inkWell.canRequestFocus, isFalse);
  });

  testWidgets('aplica colores personalizados', (tester) async {
    const activeColor = Color(0xFF123456);
    const activeBackground = Color(0xFFABCDEF);

    await tester.pumpWidget(
      _wrap(
        const TmSelectableItemCard(
          title: 'Personalizado',
          isSelected: true,
          activeColor: activeColor,
          activeBackgroundColor: activeBackground,
        ),
      ),
    );

    expect(_cardDecoration(tester).color, activeBackground);
    expect(_titleStyle(tester, 'Personalizado').color, activeColor);
  });

  testWidgets('usa el color primario del tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(primary: customPrimary));

    await tester.pumpWidget(_wrap(const TmSelectableItemCard(title: 'Tema', isSelected: true), theme: theme));

    expect(_titleStyle(tester, 'Tema').color, customPrimary);
  });

  testWidgets('el widget icon tiene prioridad sobre iconPath', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmSelectableItemCard(
          title: 'Icono',
          icon: Icon(Icons.star_outline),
          iconPath: 'assets/images/missing.svg',
        ),
      ),
    );

    expect(find.byIcon(Icons.star_outline), findsOneWidget);
    expect(find.byType(SvgPicture), findsNothing);
  });
}
