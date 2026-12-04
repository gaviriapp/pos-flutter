import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  testWidgets('renderiza los slides y los indicadores', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmCarousel(height: 200, children: [Text('Slide 1'), Text('Slide 2'), Text('Slide 3')])),
    );

    expect(find.text('Slide 1'), findsOneWidget);
    // Un dot por slide.
    expect(find.byType(AnimatedContainer), findsNWidgets(3));
  });

  testWidgets('cambia de página al deslizar', (tester) async {
    int? changed;

    await tester.pumpWidget(
      _wrap(
        TmCarousel(
          height: 200,
          onPageChanged: (index) => changed = index,
          children: const [Text('Slide 1'), Text('Slide 2'), Text('Slide 3')],
        ),
      ),
    );

    await tester.drag(find.byType(PageView), const Offset(-400, 0));
    await tester.pumpAndSettle();

    expect(changed, 1);
    expect(find.text('Slide 2'), findsOneWidget);
  });

  testWidgets('sin indicadores no renderiza dots', (tester) async {
    await tester.pumpWidget(
      _wrap(const TmCarousel(height: 200, showIndicators: false, children: [Text('Slide 1'), Text('Slide 2')])),
    );

    expect(find.byType(AnimatedContainer), findsNothing);
  });
}
