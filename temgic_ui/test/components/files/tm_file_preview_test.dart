import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

final _pngBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk'
  'YPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

void main() {
  testWidgets('renderiza nombre, tamaño e ícono por tipo', (tester) async {
    await tester.pumpWidget(_wrap(const TmFilePreview(file: TmFileItem(name: 'factura.pdf', size: 240000))));

    expect(find.text('factura.pdf'), findsOneWidget);
    expect(find.text('234 KB'), findsOneWidget);
    expect(find.byIcon(Icons.picture_as_pdf_outlined), findsOneWidget);
  });

  testWidgets('muestra thumbnail para imágenes con bytes', (tester) async {
    await tester.pumpWidget(
      _wrap(
        TmFilePreview(
          file: TmFileItem(name: 'foto.png', size: 500, bytes: _pngBytes),
        ),
      ),
    );

    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('remove dispara el callback', (tester) async {
    var removed = false;

    await tester.pumpWidget(
      _wrap(
        TmFilePreview(
          file: const TmFileItem(name: 'a.pdf', size: 100),
          onRemove: () => removed = true,
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.close));
    expect(removed, isTrue);
  });
}
