import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'models/tm_select_item.dart';

/// Control segmentado de TEMGIC UI (selección única).
///
/// `bordered: true` (default) muestra borde y separadores; `bordered: false`
/// oculta el borde y usa un fondo de barra ([backgroundColor]). El segmento
/// seleccionado siempre se pinta con [selectedColor].
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName]).
///
/// ## Ejemplo:
/// ```dart
/// TmSegmentedControl(
///   title: '¿Para dónde es el pedido?',
///   bordered: false,
///   backgroundColor: const Color(0xFFEBEBEB),
///   items: const [
///     TmSelectItem(id: 1, name: 'En el local'),
///     TmSelectItem(id: 2, name: 'Para llevar'),
///     TmSelectItem(id: 3, name: 'Domicilio'),
///   ],
///   value: 1,
///   onChanged: (id) {},
/// )
/// ```
class TmSegmentedControl extends StatelessWidget {
  /// Opciones del control
  final List<TmSelectItem> items;

  /// Id seleccionado (modo plano)
  final int? value;

  /// Callback de cambio (modo plano)
  final ValueChanged<int?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<int>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Label que aparece arriba del control
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Título opcional arriba del control (independiente del label de formulario)
  final String? title;

  /// Estilo del [title] (default `bodySemiBold`)
  final TextStyle? titleStyle;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si el control está habilitado (modo plano)
  final bool enabled;

  /// Si los segmentos se expanden para ocupar todo el ancho
  final bool expanded;

  /// Tamaño de los segmentos
  final TmButtonSize size;

  /// Si muestra borde y separadores
  final bool bordered;

  /// Fondo de la barra. Default: `surfaceVariant` si no hay borde; transparente
  /// si hay borde.
  final Color? backgroundColor;

  /// Fondo del segmento seleccionado. Default: `primary`.
  final Color? selectedColor;

  /// Color del texto del segmento seleccionado. Default: `onPrimary`.
  final Color? selectedTextColor;

  /// Color del texto de los segmentos no seleccionados. Default: `textSecondary`.
  final Color? unselectedTextColor;

  /// Color del borde (solo si [bordered]). Default: `border`.
  final Color? borderColor;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmSegmentedControl({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.labelText,
    this.labelStyle,
    this.title,
    this.titleStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.expanded = false,
    this.size = TmButtonSize.medium,
    this.bordered = true,
    this.backgroundColor,
    this.selectedColor,
    this.selectedTextColor,
    this.unselectedTextColor,
    this.borderColor,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    final field = TmFieldBinding<int>(
      value: value,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: _buildControl(context, state),
        );
      },
    );

    final heading = title;
    if (heading == null) {
      return field;
    }

    final tm = TmTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(heading, style: titleStyle ?? tm.textTheme.bodySemiBold.copyWith(color: tm.colors.textPrimary)),
        const SizedBox(height: TmSpacing.xs),
        field,
      ],
    );
  }

  Widget _buildControl(BuildContext context, TmFieldState<int> state) {
    final colors = TmTheme.of(context).colors;
    final segmentHeight = size.height - 3;

    final background = backgroundColor ?? (bordered ? Colors.transparent : colors.surfaceVariant);
    final segmentSelectedColor = selectedColor ?? colors.primary;
    final segmentSelectedTextColor = selectedTextColor ?? colors.onPrimary;
    final segmentUnselectedTextColor = unselectedTextColor ?? colors.textSecondary;

    final children = <Widget>[];
    for (var i = 0; i < items.length; i++) {
      final option = items[i];

      if (bordered && i > 0) {
        children.add(Container(width: 1.5, height: segmentHeight, color: borderColor ?? colors.border));
      }

      final segment = _Segment(
        option: option,
        selected: state.value == option.id,
        enabled: state.enabled && option.enabled,
        onTap: state.onChanged == null ? null : () => state.onChanged!(option.id),
        size: size,
        height: segmentHeight,
        selectedColor: segmentSelectedColor,
        selectedTextColor: segmentSelectedTextColor,
        unselectedTextColor: segmentUnselectedTextColor,
      );

      children.add(expanded ? Expanded(child: segment) : segment);
    }

    return Container(
      decoration: BoxDecoration(
        color: background,
        border: bordered ? Border.all(color: borderColor ?? colors.border, width: 1.5) : null,
        borderRadius: BorderRadius.circular(TmRadius.sm),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
          children: children,
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.option,
    required this.selected,
    required this.enabled,
    required this.onTap,
    required this.size,
    required this.height,
    required this.selectedColor,
    required this.selectedTextColor,
    required this.unselectedTextColor,
  });

  final TmSelectItem option;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;
  final TmButtonSize size;
  final double height;
  final Color selectedColor;
  final Color selectedTextColor;
  final Color unselectedTextColor;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final textColor = selected ? selectedTextColor : (enabled ? unselectedTextColor : colors.textDisabled);

    return Material(
      color: selected ? selectedColor : Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        splashColor: colors.primarySubtle,
        highlightColor: colors.primarySubtle,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: height),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: size.horizontalPadding),
              child: Text(
                option.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: size.textStyle(tm.textTheme).copyWith(color: textColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
