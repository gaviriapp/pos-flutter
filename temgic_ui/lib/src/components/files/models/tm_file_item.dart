import 'package:flutter/foundation.dart';

/// Estado de subida de un [TmFileItem].
enum TmUploadStatus { pending, uploading, success, error }

/// Archivo de TEMGIC UI.
///
/// Modelo que usan los componentes de la sección Files. El design system lo
/// llena al hacer el picking (`data` guarda el `XFile`/`PlatformFile` de la
/// app) y la app lo actualiza con [copyWith] para reflejar el progreso.
@immutable
class TmFileItem {
  const TmFileItem({
    required this.name,
    required this.size,
    this.bytes,
    this.mimeType,
    this.data,
    this.status = TmUploadStatus.pending,
    this.progress = 0,
  });

  /// Nombre del archivo (con extensión)
  final String name;

  /// Tamaño en bytes
  final int size;

  /// Bytes del archivo (para thumbnails/preview)
  final Uint8List? bytes;

  /// MIME type si se conoce
  final String? mimeType;

  /// Payload original de la app (`XFile`, `PlatformFile`, etc.)
  final Object? data;

  /// Estado de subida
  final TmUploadStatus status;

  /// Progreso de subida (0.0 a 1.0)
  final double progress;

  /// Extensión sin punto, en minúsculas (o null)
  String? get extension {
    final index = name.lastIndexOf('.');
    if (index == -1 || index == name.length - 1) {
      return null;
    }
    return name.substring(index + 1).toLowerCase();
  }

  /// Si el archivo es una imagen
  bool get isImage {
    final ext = extension;
    return ext != null && const ['png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp', 'heic'].contains(ext);
  }

  /// Crea una copia con los campos indicados reemplazados.
  TmFileItem copyWith({
    String? name,
    int? size,
    Uint8List? bytes,
    String? mimeType,
    Object? data,
    TmUploadStatus? status,
    double? progress,
  }) {
    return TmFileItem(
      name: name ?? this.name,
      size: size ?? this.size,
      bytes: bytes ?? this.bytes,
      mimeType: mimeType ?? this.mimeType,
      data: data ?? this.data,
      status: status ?? this.status,
      progress: progress ?? this.progress,
    );
  }
}

/// Formatea un tamaño en bytes (`1.2 MB`, `350 KB`, `800 B`).
String formatTmFileSize(int bytes) {
  if (bytes < 1024) {
    return '$bytes B';
  }
  final kb = bytes / 1024;
  if (kb < 1024) {
    return '${kb.toStringAsFixed(kb >= 100 ? 0 : 1)} KB';
  }
  final mb = kb / 1024;
  if (mb < 1024) {
    return '${mb.toStringAsFixed(mb >= 100 ? 0 : 1)} MB';
  }
  final gb = mb / 1024;
  return '${gb.toStringAsFixed(1)} GB';
}
