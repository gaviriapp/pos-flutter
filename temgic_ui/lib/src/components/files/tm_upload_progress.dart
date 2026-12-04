import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';
import '../feedback/tm_progress_bar.dart';
import 'models/tm_file_item.dart';

/// Progreso de subida de archivos de TEMGIC UI.
///
/// Es un componente de solo lectura: la app actualiza el `status` y el
/// `progress` de cada [TmFileItem] (con `copyWith`) y este widget lo refleja.
///
/// ## Ejemplo:
/// ```dart
/// TmUploadProgress(
///   files: [
///     TmFileItem(
///       name: 'factura.pdf',
///       size: 240000,
///       status: TmUploadStatus.uploading,
///       progress: 0.4,
///     ),
///   ],
///   onCancel: (file) {},
///   onRetry: (file) {},
/// )
/// ```
class TmUploadProgress extends StatelessWidget {
  /// Archivos con su estado/progreso
  final List<TmFileItem> files;

  /// Callback para cancelar una subida
  final ValueChanged<TmFileItem>? onCancel;

  /// Callback para reintentar una subida fallida
  final ValueChanged<TmFileItem>? onRetry;

  const TmUploadProgress({super.key, required this.files, this.onCancel, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < files.length; i++) ...[
          if (i > 0) const SizedBox(height: TmSpacing.md),
          _buildRow(context, files[i]),
        ],
      ],
    );
  }

  Widget _buildRow(BuildContext context, TmFileItem file) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final showProgress = file.status == TmUploadStatus.pending || file.status == TmUploadStatus.uploading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                file.name,
                overflow: TextOverflow.ellipsis,
                style: tm.textTheme.bodySM.copyWith(color: colors.textPrimary),
              ),
            ),
            const SizedBox(width: TmSpacing.xs),
            _buildStatus(context, file),
            if (file.status == TmUploadStatus.uploading && onCancel != null)
              IconButton(
                onPressed: () => onCancel!(file),
                icon: Icon(Icons.close, size: 18, color: colors.iconSecondary),
                tooltip: 'Cancelar',
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
            if (file.status == TmUploadStatus.error && onRetry != null)
              IconButton(
                onPressed: () => onRetry!(file),
                icon: Icon(Icons.refresh, size: 18, color: colors.error),
                tooltip: 'Reintentar',
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
          ],
        ),
        if (showProgress) ...[
          const SizedBox(height: TmSpacing.xxs),
          TmProgressBar(value: file.status == TmUploadStatus.pending ? 0 : file.progress),
        ],
      ],
    );
  }

  Widget _buildStatus(BuildContext context, TmFileItem file) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return switch (file.status) {
      TmUploadStatus.pending => Text(
        'En espera',
        style: tm.textTheme.labelRegular.copyWith(color: colors.textTertiary),
      ),
      TmUploadStatus.uploading => Text(
        '${(file.progress * 100).round()}%',
        style: tm.textTheme.labelRegular.copyWith(color: colors.textSecondary),
      ),
      TmUploadStatus.success => Icon(Icons.check_circle_outline, size: 18, color: colors.success),
      TmUploadStatus.error => Icon(Icons.error_outline, size: 18, color: colors.error),
    };
  }
}
