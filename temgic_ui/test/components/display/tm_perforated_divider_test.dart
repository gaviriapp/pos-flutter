import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza con alto igual al thickness', (tester) async {
    await tester.pumpWidget(_wrap(const SizedBox(width: 200, child: TmPerforatedDivider(thickness: 2))));

    final size = tester.getSize(find.byType(TmPerforatedDivider));
    expect(size.height, 2);
    expect(size.width, 200);
    expect(find.byType(CustomPaint), findsWidgets);
  });

  testWidgets('acepta dashWidth, dashGap y color custom', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const SizedBox(
          width: 200,
          child: TmPerforatedDivider(dashWidth: 8, dashGap: 6, thickness: 1, color: Color(0xFF000000)),
        ),
      ),
    );

    expect(find.byType(TmPerforatedDivider), findsOneWidget);
  });
}
