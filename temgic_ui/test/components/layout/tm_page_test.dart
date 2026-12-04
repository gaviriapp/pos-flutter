import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

void main() {
  testWidgets('TmPage raíz renderiza Scaffold, appBar y contenido', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: TmPage(
          appBar: AppBar(title: const Text('Título')),
          child: const Text('Contenido'),
        ),
      ),
    );

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('Título'), findsOneWidget);
    expect(find.text('Contenido'), findsOneWidget);
  });

  testWidgets('TmPage.content no renderiza Scaffold', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TmPage.content(child: const Text('Contenido'))));

    expect(find.byType(Scaffold), findsNothing);
    expect(find.text('Contenido'), findsOneWidget);
  });

  testWidgets('aplica el padding por defecto de 16', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TmPage(child: const SizedBox())));

    final scrollView = tester.widget<SingleChildScrollView>(find.byType(SingleChildScrollView));
    expect(scrollView.padding, const EdgeInsets.all(TmSpacing.md));
  });

  testWidgets('scrollable false usa Padding en lugar de scroll', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TmPage(scrollable: false, child: const SizedBox())));

    expect(find.byType(SingleChildScrollView), findsNothing);
    expect(
      find.descendant(
        of: find.byType(TmPage),
        matching: find.byWidgetPredicate(
          (widget) => widget is Padding && widget.padding == const EdgeInsets.all(TmSpacing.md),
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('safeArea true envuelve con SafeArea', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TmPage(child: const SizedBox())));

    expect(find.byType(SafeArea), findsOneWidget);
  });

  testWidgets('safeArea false no envuelve con SafeArea', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TmPage(safeArea: false, child: const SizedBox())));

    expect(find.byType(SafeArea), findsNothing);
  });

  testWidgets('TmPage.content aplica backgroundColor si se define', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: TmPage.content(backgroundColor: TmColorScheme.light().surfaceVariant, child: const SizedBox()),
      ),
    );

    expect(
      find.descendant(
        of: find.byType(TmPage),
        matching: find.byWidgetPredicate(
          (widget) => widget is ColoredBox && widget.color == TmColorScheme.light().surfaceVariant,
        ),
      ),
      findsOneWidget,
    );
  });
}
