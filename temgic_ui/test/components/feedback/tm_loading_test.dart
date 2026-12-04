import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('muestra spinner y mensaje', (tester) async {
    await tester.pumpWidget(_wrap(const TmLoading(message: 'Cargando...')));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Cargando...'), findsOneWidget);
  });

  testWidgets('sin mensaje solo muestra el spinner', (tester) async {
    await tester.pumpWidget(_wrap(const TmLoading()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byType(Text), findsNothing);
  });

  testWidgets('respeta el tamaño', (tester) async {
    await tester.pumpWidget(_wrap(const TmLoading(size: TmLoadingSize.small)));

    final size = tester.getSize(find.byType(CircularProgressIndicator));
    expect(size.width, TmSizes.iconSm);
    expect(size.height, TmSizes.iconSm);
  });
}
