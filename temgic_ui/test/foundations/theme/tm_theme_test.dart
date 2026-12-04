import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

void main() {
  testWidgets('TmTheme.of devuelve el fallback si no hay extensión', (tester) async {
    late TmThemeData data;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            data = TmTheme.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(data.colors.primary, TmColorScheme.light().primary);
    expect(data.textTheme.bodyMedium.fontSize, 16);
  });

  testWidgets('TmTheme.of devuelve el tema configurado', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);
    late TmThemeData data;

    await tester.pumpWidget(
      MaterialApp(
        theme: TmTheme.light(
          colors: TmColorScheme.light().copyWith(primary: customPrimary),
          fontFamily: 'Lexend',
        ),
        home: Builder(
          builder: (context) {
            data = TmTheme.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(data.colors.primary, customPrimary);
    expect(data.textTheme.bodyMedium.fontFamily, 'Lexend');
  });

  testWidgets('el preset dark usa superficies oscuras', (tester) async {
    late TmThemeData data;

    await tester.pumpWidget(
      MaterialApp(
        theme: TmTheme.dark(),
        home: Builder(
          builder: (context) {
            data = TmTheme.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(data.colors.background, TmColors.grey900);
    expect(data.colors.textPrimary, TmColors.white);
  });

  testWidgets('fontFamily se aplica a toda la escala tipográfica', (tester) async {
    final theme = TmTheme.light(fontFamily: 'Lexend');
    final data = theme.extension<TmThemeData>()!;

    expect(data.textTheme.display.fontFamily, 'Lexend');
    expect(data.textTheme.bodyMedium.fontFamily, 'Lexend');
    expect(data.textTheme.labelRegular.fontFamily, 'Lexend');
  });

  test('TmColorScheme.lerp interpola colores', () {
    final a = TmColorScheme.light();
    final b = TmColorScheme.dark();
    final mid = TmColorScheme.lerp(a, b, 0.5);

    expect(mid.background, Color.lerp(a.background, b.background, 0.5));
    expect(mid.textPrimary, Color.lerp(a.textPrimary, b.textPrimary, 0.5));
  });

  test('TmThemeData.lerp interpola los tokens', () {
    final a = TmThemeData(
      colors: TmColorScheme.light(),
      textTheme: TmTextTheme.defaults(fontFamily: 'Lexend'),
      shadows: TmShadows.light(),
    );
    final b = TmThemeData(
      colors: TmColorScheme.dark(),
      textTheme: TmTextTheme.defaults(fontFamily: 'Arial'),
      shadows: TmShadows.dark(),
    );

    final mid = a.lerp(b, 0.5);

    expect(mid.colors.background, Color.lerp(a.colors.background, b.colors.background, 0.5));
    expect(mid.textTheme.bodyMedium.fontSize, 16);
  });

  test('TmTheme define los themes de overlay', () {
    final theme = TmTheme.light();

    expect(theme.tooltipTheme.decoration, isA<BoxDecoration>());
    expect(theme.tooltipTheme.textStyle, isNotNull);
    expect(theme.dialogTheme.shape, isA<RoundedRectangleBorder>());
    expect(theme.dialogTheme.backgroundColor, TmColorScheme.light().surface);
    expect(theme.bottomSheetTheme.showDragHandle, isTrue);
    expect(theme.bottomSheetTheme.backgroundColor, TmColorScheme.light().surface);
    expect(theme.popupMenuTheme.shape, isA<RoundedRectangleBorder>());
    expect(theme.popupMenuTheme.color, TmColorScheme.light().surface);
  });

  testWidgets('un componente usa el color primario del tema', (tester) async {
    const customPrimary = Color(0xFF6C4DF6);

    await tester.pumpWidget(
      MaterialApp(
        theme: TmTheme.light(colors: TmColorScheme.light().copyWith(primary: customPrimary)),
        home: Scaffold(
          body: TmButton(label: 'Enviar', onPressed: () {}),
        ),
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    final background = button.style?.backgroundColor?.resolve(<WidgetState>{});

    expect(background, customPrimary);
  });
}
