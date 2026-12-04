import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final filesDirectory = WidgetbookComponent(
  name: 'Files',
  useCases: [
    WidgetbookUseCase(
      name: 'File Upload',
      builder: (context) {
        final maxFiles = context.knobs.int.slider(
          label: 'Max Files',
          initialValue: 5,
          min: 1,
          max: 10,
        );
        final maxSizeMb = context.knobs.int.slider(
          label: 'Max Size (MB)',
          initialValue: 5,
          min: 1,
          max: 20,
        );
        final extensions = context.knobs.object.dropdown(
          label: 'Allowed Extensions',
          options: const ['Any', 'Images', 'PDF'],
          initialOption: 'Any',
        );

        return _FileUploadDemo(
          maxFiles: maxFiles,
          maxSize: maxSizeMb * 1024 * 1024,
          allowedExtensions: switch (extensions) {
            'Images' => const ['png', 'jpg', 'jpeg'],
            'PDF' => const ['pdf'],
            _ => null,
          },
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Image Picker',
      builder: (context) {
        final multiple = context.knobs.boolean(
          label: 'Multiple',
          initialValue: true,
        );
        final maxFiles = context.knobs.int.slider(
          label: 'Max Files',
          initialValue: 3,
          min: 1,
          max: 6,
        );
        final galleryOnly = context.knobs.boolean(
          label: 'Gallery only',
          initialValue: false,
        );

        return _ImagePickerDemo(
          multiple: multiple,
          maxFiles: maxFiles,
          sources: galleryOnly
              ? const [TmImageSource.gallery]
              : const [TmImageSource.camera, TmImageSource.gallery],
        );
      },
    ),
    WidgetbookUseCase(
      name: 'File Preview',
      builder: (context) => const _FilePreviewDemo(),
    ),
    WidgetbookUseCase(
      name: 'Upload Progress',
      builder: (context) => const _UploadProgressDemo(),
    ),
  ],
);

class _Preview extends StatelessWidget {
  const _Preview({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          child: child,
        ),
      ),
    );
  }
}

class _FileUploadDemo extends StatefulWidget {
  const _FileUploadDemo({
    required this.maxFiles,
    required this.maxSize,
    this.allowedExtensions,
  });

  final int maxFiles;
  final int maxSize;
  final List<String>? allowedExtensions;

  @override
  State<_FileUploadDemo> createState() => _FileUploadDemoState();
}

class _FileUploadDemoState extends State<_FileUploadDemo> {
  List<TmFileItem> _files = const [];

  @override
  Widget build(BuildContext context) {
    return _Preview(
      child: TmFileUpload(
        labelText: 'Adjuntos',
        helperText: 'PDF, imágenes o cualquier archivo',
        addLabel: 'Adjuntar archivo',
        hint:
            'Máximo ${widget.maxFiles} archivos · '
            '${formatTmFileSize(widget.maxSize)} por archivo',
        maxFiles: widget.maxFiles,
        maxSize: widget.maxSize,
        allowedExtensions: widget.allowedExtensions,
        files: _files,
        onChanged: (files) => setState(() => _files = files),
      ),
    );
  }
}

class _ImagePickerDemo extends StatefulWidget {
  const _ImagePickerDemo({
    required this.multiple,
    required this.maxFiles,
    required this.sources,
  });

  final bool multiple;
  final int maxFiles;
  final List<TmImageSource> sources;

  @override
  State<_ImagePickerDemo> createState() => _ImagePickerDemoState();
}

class _ImagePickerDemoState extends State<_ImagePickerDemo> {
  List<TmFileItem> _files = const [];

  @override
  Widget build(BuildContext context) {
    return _Preview(
      child: TmImagePicker(
        labelText: 'Fotos',
        helperText: 'Cámara o galería',
        multiple: widget.multiple,
        maxFiles: widget.maxFiles,
        maxSize: 10 * 1024 * 1024,
        sources: widget.sources,
        value: _files,
        onChanged: (files) => setState(() => _files = files),
      ),
    );
  }
}

final _tinyImageBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk'
  'YPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

class _FilePreviewDemo extends StatelessWidget {
  const _FilePreviewDemo();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Archivos con distintos tipos',
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
          const SizedBox(height: 16),
          TmCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                TmFilePreview(
                  file: TmFileItem(name: 'factura-2024-001.pdf', size: 240000),
                  onRemove: () {},
                ),
                TmFilePreview(
                  file: TmFileItem(
                    name: 'foto-producto.png',
                    size: 1250000,
                    bytes: _tinyImageBytes,
                  ),
                  onRemove: () {},
                ),
                TmFilePreview(
                  file: TmFileItem(name: 'reporte-ventas.xlsx', size: 84000),
                  onRemove: () {},
                ),
                TmFilePreview(
                  file: TmFileItem(name: 'respaldo.zip', size: 15400000),
                  onRemove: () {},
                ),
                TmFilePreview(
                  file: TmFileItem(name: 'sin-acciones.docx', size: 12000),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UploadProgressDemo extends StatefulWidget {
  const _UploadProgressDemo();

  @override
  State<_UploadProgressDemo> createState() => _UploadProgressDemoState();
}

class _UploadProgressDemoState extends State<_UploadProgressDemo> {
  Timer? _timer;

  List<TmFileItem> _files = const [
    TmFileItem(name: 'factura.pdf', size: 240000),
    TmFileItem(name: 'foto.png', size: 1250000),
    TmFileItem(name: 'reporte.xlsx', size: 84000),
  ];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _start() {
    _timer?.cancel();

    setState(() {
      _files = [
        const TmFileItem(
          name: 'factura.pdf',
          size: 240000,
          status: TmUploadStatus.uploading,
        ),
        const TmFileItem(name: 'foto.png', size: 1250000),
        const TmFileItem(
          name: 'reporte.xlsx',
          size: 84000,
          status: TmUploadStatus.error,
        ),
      ];
    });

    _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (!mounted) {
        return;
      }

      setState(() {
        _files = _files.map((file) {
          if (file.status == TmUploadStatus.pending) {
            return file.copyWith(status: TmUploadStatus.uploading, progress: 0);
          }
          if (file.status == TmUploadStatus.uploading) {
            final next = (file.progress + 0.1).clamp(0.0, 1.0);
            return file.copyWith(
              progress: next,
              status: next >= 1
                  ? TmUploadStatus.success
                  : TmUploadStatus.uploading,
            );
          }
          return file;
        }).toList();
      });

      final finished = _files.every(
        (file) =>
            file.status == TmUploadStatus.success ||
            file.status == TmUploadStatus.error,
      );
      if (finished) {
        timer.cancel();
      }
    });
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _files = const [
        TmFileItem(name: 'factura.pdf', size: 240000),
        TmFileItem(name: 'foto.png', size: 1250000),
        TmFileItem(name: 'reporte.xlsx', size: 84000),
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TmUploadProgress(
            files: _files,
            onCancel: (file) {
              setState(() {
                _files = _files
                    .map(
                      (item) => item.name == file.name
                          ? item.copyWith(status: TmUploadStatus.error)
                          : item,
                    )
                    .toList();
              });
            },
            onRetry: (file) {
              setState(() {
                _files = _files
                    .map(
                      (item) => item.name == file.name
                          ? item.copyWith(
                              status: TmUploadStatus.uploading,
                              progress: 0,
                            )
                          : item,
                    )
                    .toList();
              });
            },
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              TmButton(label: 'Simular subida', onPressed: _start),
              const SizedBox(width: 12),
              TmButton(
                label: 'Reiniciar',
                variant: TmButtonVariant.outlined,
                onPressed: _reset,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
