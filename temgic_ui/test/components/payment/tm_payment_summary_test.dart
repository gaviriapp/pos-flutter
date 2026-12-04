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
  testWidgets('muestra filas y total', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmPaymentSummary(
          rows: [
            TmTicketSummaryRow(label: 'Total', value: '\$19.04'),
            TmTicketSummaryRow(label: 'Recibido', value: '\$20.00'),
          ],
          totalLabel: 'Cambio',
          totalValue: '\$0.96',
          totalCaption: 'Devuelta al cliente',
        ),
      ),
    );

    expect(find.text('Total'), findsOneWidget);
    expect(find.text('\$19.04'), findsOneWidget);
    expect(find.text('Recibido'), findsOneWidget);
    expect(find.text('CAMBIO'), findsOneWidget);
    expect(find.text('\$0.96'), findsOneWidget);
    expect(find.text('Devuelta al cliente'), findsOneWidget);
  });

  testWidgets('sin totalValue no muestra bloque de total', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const TmPaymentSummary(
          rows: [TmTicketSummaryRow(label: 'Total', value: '\$10')],
        ),
      ),
    );

    expect(find.text('TOTAL'), findsNothing);
  });

  testWidgets('la fila de descuento usa el color success del tema', (tester) async {
    const customSuccess = Color(0xFF00AA55);
    final theme = TmTheme.light(colors: TmColorScheme.light().copyWith(success: customSuccess));

    await tester.pumpWidget(
      _wrap(
        const TmPaymentSummary(
          rows: [TmTicketSummaryRow(label: 'Descuento', value: '-\$1.00', variant: TmTicketSummaryRowVariant.discount)],
        ),
        theme: theme,
      ),
    );

    final text = tester.widget<Text>(find.text('-\$1.00'));
    expect(text.style?.color, customSuccess);
  });
}
