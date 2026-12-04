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
  setUp(() {
    TmFilePickerService.debugPickImagesOverride = null;
  });

  tearDown(() {
    TmFilePickerService.debugPickImagesOverride = null;
  });

  testWidgets('agrega imágenes y muestra thumbnails', (tester) async {
    TmFilePickerService.debugPickImagesOverride = (source, multiple) async => [
      TmFileItem(name: 'foto.png', size: 500, bytes: _pngBytes),
    ];

    var files = const <TmFileItem>[];

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return _wrap(
            TmImagePicker(
              sources: const [TmImageSource.gallery],
              value: files,
              onChanged: (value) => setState(() => files = value),
            ),
          );
        },
      ),
    );

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();

    expect(files.single.name, 'foto.png');
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('muestra el sheet de cámara/galería', (tester) async {
    TmFilePickerService.debugPickImagesOverride = (source, multiple) async => [
      TmFileItem(name: 'camara.png', size: 500, bytes: _pngBytes),
    ];

    List<TmFileItem>? files;

    await tester.pumpWidget(_wrap(TmImagePicker(onChanged: (value) => files = value)));

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();

    expect(find.text('Cámara'), findsOneWidget);
    expect(find.text('Galería'), findsOneWidget);

    await tester.tap(find.text('Galería'));
    await tester.pumpAndSettle();

    expect(files!.single.name, 'camara.png');
  });

  testWidgets('respeta maxFiles', (tester) async {
    TmFilePickerService.debugPickImagesOverride = (source, multiple) async => [
      TmFileItem(name: 'a.png', size: 100, bytes: _pngBytes),
      TmFileItem(name: 'b.png', size: 100, bytes: _pngBytes),
    ];

    List<TmFileItem>? files;

    await tester.pumpWidget(
      _wrap(TmImagePicker(sources: const [TmImageSource.gallery], maxFiles: 1, onChanged: (value) => files = value)),
    );

    await tester.tap(find.text('Agregar'));
    await tester.pumpAndSettle();

    expect(files!.length, 1);
    expect(find.text('Máximo 1 imágenes'), findsOneWidget);
  });

  testWidgets('quita imágenes', (tester) async {
    var files = [TmFileItem(name: 'foto.png', size: 100, bytes: _pngBytes)];

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return _wrap(
            TmImagePicker(
              sources: const [TmImageSource.gallery],
              value: files,
              onChanged: (value) => setState(() => files = value),
            ),
          );
        },
      ),
    );

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(files, isEmpty);
  });
}
