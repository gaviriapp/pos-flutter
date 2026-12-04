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
  testWidgets('boxed: label en mayúsculas, mensaje e ícono por variante', (tester) async {
    await tester.pumpWidget(_wrap(const TmNote(label: 'Chef Note', message: 'Sin cebolla por favor')));

    expect(find.text('CHEF NOTE'), findsOneWidget);
    expect(find.text('Sin cebolla por favor'), findsOneWidget);
    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
  });

  testWidgets('inline: ícono + texto, sin label', (tester) async {
    await tester.pumpWidget(_wrap(const TmNote(message: 'Sin cebolla', style: TmNoteStyle.inline)));

    expect(find.text('Sin cebolla'), findsOneWidget);
    expect(find.text('CHEF NOTE'), findsNothing);
  });

  testWidgets('content custom tiene prioridad sobre message', (tester) async {
    await tester.pumpWidget(_wrap(const TmNote(message: 'ignorado', content: Text('contenido custom'))));

    expect(find.text('contenido custom'), findsOneWidget);
    expect(find.text('ignorado'), findsNothing);
  });

  testWidgets('ícono custom reemplaza el default', (tester) async {
    await tester.pumpWidget(_wrap(const TmNote(message: 'Hola', icon: Icons.star_outline)));

    expect(find.byIcon(Icons.star_outline), findsOneWidget);
    expect(find.byIcon(Icons.warning_amber_rounded), findsNothing);
  });

  testWidgets('usa el color de la variante del tema', (tester) async {
    const customPrimary = Color(0xFF123456);
    final theme = TmTheme.light(
      colors: TmColorScheme.light().copyWith(primary: customPrimary, primarySubtle: const Color(0xFFE0E7FF)),
    );

    await tester.pumpWidget(
      _wrap(
        const TmNote(message: 'Hola', variant: TmNoteVariant.info),
        theme: theme,
      ),
    );

    final icon = tester.widget<Icon>(find.byIcon(Icons.info_outline));
    expect(icon.color, customPrimary);
  });
}
