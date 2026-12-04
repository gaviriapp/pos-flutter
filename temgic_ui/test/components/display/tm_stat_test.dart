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
  testWidgets('renderiza label, value, delta y helper', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmStat(label: 'Ventas hoy', value: '\$1.2M', delta: '+12%', trend: TmStatTrend.up, helperText: 'vs ayer'),
      ),
    );

    expect(find.text('Ventas hoy'), findsOneWidget);
    expect(find.text('\$1.2M'), findsOneWidget);
    expect(find.text('+12%'), findsOneWidget);
    expect(find.text('vs ayer'), findsOneWidget);
    expect(find.byIcon(Icons.trending_up), findsOneWidget);
  });

  testWidgets('trend up usa el color success del tema', (tester) async {
    const customSuccess = Color(0xFF00AA00);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(success: customSuccess));

    await tester.pumpWidget(
      _wrap(
        const TmStat(label: 'Ventas', value: '10', delta: '+5%', trend: TmStatTrend.up),
        theme: theme,
      ),
    );

    final icon = tester.widget<Icon>(find.byIcon(Icons.trending_up));
    expect(icon.color, customSuccess);
  });

  testWidgets('trend down usa trending_down', (tester) async {
    await tester.pumpWidget(_wrap(const TmStat(label: 'Pedidos', value: '48', delta: '-3%', trend: TmStatTrend.down)));

    expect(find.byIcon(Icons.trending_down), findsOneWidget);
  });
}
