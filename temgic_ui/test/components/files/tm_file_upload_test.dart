import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

Widget _wrap(Widget child) => MaterialApp(
  home: Scaffold(body: Center(child: child)),
);

void main() {
  setUp(() {
    TmFilePickerService.debugPickFilesOverride = null;
  });

  tearDown(() {
    TmFilePickerService.debugPickFilesOverride = null;
  });

  testWidgets('agrega archivos al hacer picking', (tester) async {
    TmFilePickerService.debugPickFilesOverride = (_) async => const [TmFileItem(name: 'factura.pdf', size: 1000)];

    List<TmFileItem>? files;

    await tester.pumpWidget(_wrap(TmFileUpload(onChanged: (value) => files = value)));

    await tester.tap(find.text('Adjuntar archivo'));
    await tester.pumpAndSettle();

    expect(files, isNotNull);
    expect(files!.single.name, 'factura.pdf');
  });

  testWidgets('respeta maxFiles', (tester) async {
    TmFilePickerService.debugPickFilesOverride = (_) async => const [
      TmFileItem(name: 'a.pdf', size: 100),
      TmFileItem(name: 'b.pdf', size: 100),
    ];

    List<TmFileItem>? files;

    await tester.pumpWidget(_wrap(TmFileUpload(maxFiles: 1, onChanged: (value) => files = value)));

    await tester.tap(find.text('Adjuntar archivo'));
    await tester.pumpAndSettle();

    expect(files!.length, 1);
    expect(find.text('Máximo 1 archivos'), findsOneWidget);
  });

  testWidgets('respeta maxSize', (tester) async {
    TmFilePickerService.debugPickFilesOverride = (_) async => const [
      TmFileItem(name: 'grande.pdf', size: 10 * 1024 * 1024),
    ];

    List<TmFileItem>? files;

    await tester.pumpWidget(_wrap(TmFileUpload(maxSize: 1024 * 1024, onChanged: (value) => files = value)));

    await tester.tap(find.text('Adjuntar archivo'));
    await tester.pumpAndSettle();

    expect(files, isNull);
    expect(find.textContaining('supera'), findsOneWidget);
  });

  testWidgets('quita archivos', (tester) async {
    var files = const [TmFileItem(name: 'factura.pdf', size: 100)];

    await tester.pumpWidget(
      StatefulBuilder(
        builder: (context, setState) {
          return _wrap(TmFileUpload(files: files, onChanged: (value) => setState(() => files = value)));
        },
      ),
    );

    expect(find.text('factura.pdf'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();

    expect(files, isEmpty);
  });

  testWidgets('reactive muestra error después de touched', (tester) async {
    final control = FormControl<List<TmFileItem>>(validators: [Validators.required]);

    await tester.pumpWidget(
      _wrap(
        TmFileUpload(
          labelText: 'Adjuntos',
          formControl: control,
          validationMessages: {ValidationMessage.required: (_) => 'Adjunta al menos un archivo'},
        ),
      ),
    );

    expect(find.text('Adjunta al menos un archivo'), findsNothing);

    control.markAsTouched();
    control.updateValueAndValidity();
    await tester.pump();

    expect(find.text('Adjunta al menos un archivo'), findsOneWidget);
  });
}
