import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'models/tm_file_item.dart';
import 'tm_file_picker_service.dart';
import 'tm_file_preview.dart';

/// Zona para adjuntar archivos de TEMGIC UI.
///
/// El design system hace el picking con `file_picker` y valida
/// [maxFiles], [maxSize] y [allowedExtensions]. Soporta modo plano
/// ([files]/[onChanged]) y reactive ([formControl] o [formControlName] con
/// `FormControl<List<TmFileItem>>`).
///
/// **iOS:** la app debe configurar los permisos correspondientes en su
/// `Info.plist` cuando aplique.
///
/// ## Ejemplo:
/// ```dart
/// TmFileUpload(
///   labelText: 'Adjuntos',
///   maxFiles: 5,
///   maxSize: 5 * 1024 * 1024,
///   allowedExtensions: const ['pdf', 'png'],
///   files: const [],
///   onChanged: (files) {},
/// )
/// ```
class TmFileUpload extends StatefulWidget {
  /// Label que aparece arriba
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si está habilitado (modo plano)
  final bool enabled;

  /// Archivos actuales (modo plano)
  final List<TmFileItem> files;

  /// Callback de cambio (modo plano)
  final ValueChanged<List<TmFileItem>>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<List<TmFileItem>>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  /// Máximo de archivos permitidos
  final int maxFiles;

  /// Tamaño máximo por archivo en bytes
  final int? maxSize;

  /// Extensiones permitidas (sin punto)
  final List<String>? allowedExtensions;

  /// Texto del botón de adjuntar
  final String addLabel;

  /// Texto de apoyo dentro de la zona
  final String? hint;

  const TmFileUpload({
    super.key,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.files = const [],
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.validationMessages,
    this.showErrors = true,
    this.maxFiles = 5,
    this.maxSize,
    this.allowedExtensions,
    this.addLabel = 'Adjuntar archivo',
    this.hint,
  });

  @override
  State<TmFileUpload> createState() => _TmFileUploadState();
}

class _TmFileUploadState extends State<TmFileUpload> {
  String? _validationError;
  bool _picking = false;

  Future<void> _pick(TmFieldState<List<TmFileItem>> state) async {
    if (_picking) {
      return;
    }
    setState(() => _picking = true);

    try {
      final picked = await TmFilePickerService.pickFiles(allowedExtensions: widget.allowedExtensions);

      if (!mounted || picked.isEmpty) {
        return;
      }

      final current = state.value ?? const <TmFileItem>[];
      final accepted = <TmFileItem>[];
      String? error;

      for (final file in picked) {
        if (current.length + accepted.length >= widget.maxFiles) {
          error = 'Máximo ${widget.maxFiles} archivos';
          break;
        }
        if (widget.maxSize != null && file.size > widget.maxSize!) {
          error = '${file.name} supera ${formatTmFileSize(widget.maxSize!)}';
          continue;
        }
        accepted.add(file);
      }

      if (accepted.isNotEmpty) {
        state.onChanged?.call([...current, ...accepted]);
      }
      setState(() => _validationError = error);
    } finally {
      if (mounted) {
        setState(() => _picking = false);
      }
    }
  }

  void _remove(TmFieldState<List<TmFileItem>> state, int index) {
    final current = [...(state.value ?? const <TmFileItem>[])];
    if (index < 0 || index >= current.length) {
      return;
    }
    current.removeAt(index);
    state.onChanged?.call(current);
    setState(() => _validationError = null);
  }

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<List<TmFileItem>>(
      value: widget.files,
      onChanged: widget.onChanged == null
          ? null
          : (files) {
              if (files != null) {
                widget.onChanged!(files);
              }
            },
      formControl: widget.formControl,
      formControlName: widget.formControlName,
      validationMessages: widget.validationMessages,
      showErrors: widget.showErrors,
      enabled: widget.enabled,
      builder: (context, state) {
        final files = state.value ?? const <TmFileItem>[];

        return TmFieldLayout(
          labelText: widget.labelText,
          labelStyle: widget.labelStyle,
          helperText: widget.helperText,
          errorText: state.errorText ?? widget.errorText ?? _validationError,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (files.length < widget.maxFiles) ...[
                _buildAddArea(context, state),
                if (files.isNotEmpty) const SizedBox(height: TmSpacing.xs),
              ],
              for (var i = 0; i < files.length; i++)
                TmFilePreview(file: files[i], onRemove: state.onChanged == null ? null : () => _remove(state, i)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAddArea(BuildContext context, TmFieldState<List<TmFileItem>> state) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final canPick = state.enabled && state.onChanged != null && !_picking;

    return Material(
      color: colors.surfaceVariant,
      borderRadius: BorderRadius.circular(TmRadius.sm),
      child: InkWell(
        onTap: canPick ? () => _pick(state) : null,
        borderRadius: BorderRadius.circular(TmRadius.sm),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(TmSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(TmRadius.sm),
            border: Border.all(color: colors.border),
          ),
          child: Column(
            children: [
              if (_picking)
                SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: colors.primary))
              else
                Icon(Icons.upload_file_outlined, size: 28, color: colors.iconSecondary),
              const SizedBox(height: TmSpacing.xs),
              Text(widget.addLabel, style: tm.textTheme.bodySMMedium.copyWith(color: colors.primary)),
              if (widget.hint != null) ...[
                const SizedBox(height: 2),
                Text(
                  widget.hint!,
                  textAlign: TextAlign.center,
                  style: tm.textTheme.labelRegular.copyWith(color: colors.textSecondary),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
