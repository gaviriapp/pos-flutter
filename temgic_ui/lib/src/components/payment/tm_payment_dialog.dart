import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_button.dart';
import '../inputs/tm_number_input.dart';
import '../inputs/tm_numeric_keypad.dart';
import '../overlay/tm_dialog.dart';
import '../selection/models/tm_select_item.dart';
import 'models/tm_payment_result.dart';
import 'tm_payment_method_selector.dart';
import 'tm_payment_summary.dart';

/// Diálogo de pago de TEMGIC UI.
///
/// UI para cobrar un total: seleccionar método, capturar el valor recibido
/// (cuando aplica) y mostrar el cambio. No hace transacciones, llamadas API ni
/// conoce modelos de negocio: solo [onConfirm] con un [TmPaymentResult].
///
/// Es un widget **embebible** (puede ocupar el mismo espacio que el ticket) y
/// además expone [TmPaymentDialog.show] para abrirlo como diálogo modal.
///
/// ## Ejemplo (como diálogo):
/// ```dart
/// final result = await TmPaymentDialog.show(
///   context,
///   total: 85000,
///   amountFormatter: (v) => '\$85.000',
///   methods: const [
///     TmSelectItem(id: 1, name: 'Efectivo', icon: Icons.payments_outlined),
///     TmSelectItem(id: 2, name: 'Tarjeta', icon: Icons.credit_card),
///   ],
///   requiresAmount: (id) => id == 1,
/// );
/// if (result != null) {
///   // la app decide qué hacer
/// }
/// ```
class TmPaymentDialog extends StatefulWidget {
  /// Total a pagar
  final num total;

  /// Métodos de pago disponibles
  final List<TmSelectItem> methods;

  /// Formatea un monto (moneda). Default `v.toString()`.
  final String Function(num amount)? amountFormatter;

  /// Método seleccionado inicialmente
  final int? initialMethodId;

  /// Predicado que indica si un método requiere capturar el valor recibido
  /// (default: ninguno)
  final bool Function(int? methodId)? requiresAmount;

  /// Permite decimales en el valor recibido
  final bool allowDecimals;

  /// Valores sugeridos (null = se generan automáticamente desde [total])
  final List<num>? suggestedAmounts;

  /// Si muestra el teclado numérico visual.
  ///
  /// Cuando es true, el campo "Recibido" se marca como solo lectura para no
  /// abrir el teclado del sistema: la única entrada es el teclado visual.
  final bool showKeypad;

  /// Modo panel: ocupa el alto disponible y deja el bloque inferior (teclado y
  /// acciones) fijo, con el cuerpo scrolleable. Requiere alto acotado.
  ///
  /// Si es false, todo el contenido scrollea como una sola unidad (seguro en
  /// cualquier contexto).
  final bool fillHeight;

  /// Padding del contenido
  final EdgeInsetsGeometry padding;

  /// Título del diálogo
  final String title;

  /// Label sobre el total
  final String totalLabel;

  /// Label del selector de métodos
  final String methodLabel;

  /// Label del campo recibido
  final String receivedLabel;

  /// Label del cambio
  final String changeLabel;

  /// Label del faltante
  final String remainingLabel;

  /// Label del atajo "exacto"
  final String exactLabel;

  /// Label del botón cancelar
  final String cancelLabel;

  /// Label del botón confirmar
  final String confirmLabel;

  /// Contenido adicional (debajo del bloque de pago)
  final Widget? extra;

  /// Footer custom (tiene prioridad sobre los botones)
  final Widget? footer;

  /// Callback al confirmar con un pago válido
  final ValueChanged<TmPaymentResult>? onConfirm;

  /// Callback al cancelar
  final VoidCallback? onCancel;

  /// Callback de cierre (X). null = sin botón de cerrar
  final VoidCallback? onClose;

  const TmPaymentDialog({
    super.key,
    required this.total,
    required this.methods,
    this.amountFormatter,
    this.initialMethodId,
    this.requiresAmount,
    this.allowDecimals = false,
    this.suggestedAmounts,
    this.showKeypad = false,
    this.fillHeight = false,
    this.padding = EdgeInsets.zero,
    this.title = 'Pagar',
    this.totalLabel = 'TOTAL A PAGAR',
    this.methodLabel = 'Método de pago',
    this.receivedLabel = 'Recibido',
    this.changeLabel = 'Cambio',
    this.remainingLabel = 'Falta',
    this.exactLabel = 'Exacto',
    this.cancelLabel = 'Cancelar',
    this.confirmLabel = 'Confirmar',
    this.extra,
    this.footer,
    this.onConfirm,
    this.onCancel,
    this.onClose,
  });

  /// Abre [TmPaymentDialog] como diálogo modal y devuelve el resultado.
  static Future<TmPaymentResult?> show(
    BuildContext context, {
    required num total,
    required List<TmSelectItem> methods,
    String Function(num amount)? amountFormatter,
    int? initialMethodId,
    bool Function(int? methodId)? requiresAmount,
    bool allowDecimals = false,
    List<num>? suggestedAmounts,
    bool showKeypad = false,
    EdgeInsetsGeometry padding = const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.md),
    String title = 'Pagar',
    String totalLabel = 'TOTAL A PAGAR',
    String methodLabel = 'Método de pago',
    String receivedLabel = 'Recibido',
    String changeLabel = 'Cambio',
    String remainingLabel = 'Falta',
    String exactLabel = 'Exacto',
    String cancelLabel = 'Cancelar',
    String confirmLabel = 'Confirmar',
    Widget? extra,
    ValueChanged<TmPaymentResult>? onConfirm,
    VoidCallback? onCancel,
    bool barrierDismissible = true,
  }) {
    return TmDialog.showContent<TmPaymentResult>(
      context,
      barrierDismissible: barrierDismissible,
      content: TmPaymentDialog(
        total: total,
        methods: methods,
        amountFormatter: amountFormatter,
        initialMethodId: initialMethodId,
        requiresAmount: requiresAmount,
        allowDecimals: allowDecimals,
        suggestedAmounts: suggestedAmounts,
        showKeypad: showKeypad,
        fillHeight: showKeypad,
        padding: padding,
        title: title,
        totalLabel: totalLabel,
        methodLabel: methodLabel,
        receivedLabel: receivedLabel,
        changeLabel: changeLabel,
        remainingLabel: remainingLabel,
        exactLabel: exactLabel,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
        extra: extra,
        onConfirm: (result) {
          onConfirm?.call(result);
          Navigator.of(context, rootNavigator: true).pop(result);
        },
        onCancel: () {
          onCancel?.call();
          Navigator.of(context, rootNavigator: true).pop();
        },
        onClose: () {
          onCancel?.call();
          Navigator.of(context, rootNavigator: true).pop();
        },
      ),
    );
  }

  @override
  State<TmPaymentDialog> createState() => _TmPaymentDialogState();
}

class _TmPaymentDialogState extends State<TmPaymentDialog> {
  late int? _methodId;
  final _receivedController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _methodId = widget.initialMethodId;
    _receivedController.addListener(_onReceivedChanged);
  }

  @override
  void dispose() {
    _receivedController
      ..removeListener(_onReceivedChanged)
      ..dispose();
    super.dispose();
  }

  void _onReceivedChanged() => setState(() {});

  bool get _requiresAmount => widget.requiresAmount?.call(_methodId) ?? false;

  num? get _received {
    final text = _receivedController.text.trim();
    if (text.isEmpty) {
      return null;
    }
    return num.tryParse(text);
  }

  num? get _change {
    final received = _received;
    if (received == null) {
      return null;
    }
    return received - widget.total;
  }

  bool get _isValid {
    if (_methodId == null) {
      return false;
    }
    if (!_requiresAmount) {
      return true;
    }
    final received = _received;
    return received != null && received >= widget.total;
  }

  String _format(num amount) => (widget.amountFormatter ?? (v) => v.toString())(amount);

  void _setReceived(num amount) {
    _receivedController.text = amount % 1 == 0 ? amount.toInt().toString() : amount.toString();
  }

  void _onKey(String key) {
    _receivedController.text = '${_receivedController.text}$key';
  }

  void _onBackspace() {
    final text = _receivedController.text;
    if (text.isEmpty) {
      return;
    }
    _receivedController.text = text.substring(0, text.length - 1);
  }

  void _confirm() {
    if (!_isValid) {
      return;
    }
    final requiresAmount = _requiresAmount;
    final received = requiresAmount ? _received : null;

    widget.onConfirm?.call(
      TmPaymentResult(
        total: widget.total,
        methodId: _methodId,
        amountReceived: received,
        change: requiresAmount && received != null ? received - widget.total : null,
      ),
    );
  }

  List<num> get _suggestions {
    if (!_requiresAmount) {
      return const [];
    }
    final explicit = widget.suggestedAmounts;
    if (explicit != null) {
      return explicit;
    }
    return _defaultSuggestions(widget.total);
  }

  static List<num> _defaultSuggestions(num total) {
    if (total <= 0) {
      return const [];
    }
    num step = 1;
    while (step * 10 <= total) {
      step *= 10;
    }
    var next = (total / step).ceil() * step;
    if (next <= total) {
      next = total + step;
    }
    final nextTen = (total / (step * 10)).ceil() * (step * 10);

    final result = <num>{next, nextTen}.where((amount) => amount > total).toList()..sort();
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final header = _buildHeader(tm);
    final body = _buildBody(tm);

    if (!widget.fillHeight) {
      return SingleChildScrollView(
        padding: widget.padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            header,
            Divider(height: 1, color: colors.divider),
            const SizedBox(height: TmSpacing.md),
            body,
            const SizedBox(height: TmSpacing.lg),
            _buildKeyAndActions(),
          ],
        ),
      );
    }

    return Padding(
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.max,
        children: [
          header,
          Divider(height: 1, color: colors.divider),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: TmSpacing.md),
              child: body,
            ),
          ),
          const SizedBox(height: TmSpacing.md),
          Divider(height: 1, color: colors.divider),
          const SizedBox(height: TmSpacing.sm),
          _buildKeyAndActions(),
        ],
      ),
    );
  }

  Widget _buildBody(TmThemeData tm) {
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.totalLabel.toUpperCase(), style: tm.textTheme.label.copyWith(color: colors.textTertiary)),
        const SizedBox(height: TmSpacing.xxs),
        Text(_format(widget.total), style: tm.textTheme.headingXL.copyWith(color: colors.textPrimary)),
        const SizedBox(height: TmSpacing.md),
        TmPaymentMethodSelector(
          labelText: widget.methodLabel,
          items: widget.methods,
          value: _methodId,
          layout: TmPaymentMethodLayout.grid,
          onChanged: (id) => setState(() => _methodId = id),
        ),
        if (_requiresAmount) ...[
          const SizedBox(height: TmSpacing.md),
          TmNumberInput(
            labelText: widget.receivedLabel,
            hintText: '0',
            controller: _receivedController,
            allowDecimals: widget.allowDecimals,
            readOnly: widget.showKeypad,
          ),
          const SizedBox(height: TmSpacing.sm),
          _buildSuggestions(),
          const SizedBox(height: TmSpacing.md),
          _buildChange(),
        ],
        if (widget.extra != null) ...[const SizedBox(height: TmSpacing.md), widget.extra!],
      ],
    );
  }

  Widget _buildKeyAndActions() {
    final actions = _buildActions();
    if (widget.footer != null || !widget.showKeypad || !_requiresAmount) {
      return actions;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildKeypad(),
        const SizedBox(height: TmSpacing.sm),
        actions,
      ],
    );
  }

  Widget _buildHeader(TmThemeData tm) {
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Text(widget.title, style: tm.textTheme.subheadingSM.copyWith(color: colors.textPrimary)),
        ),
        if (widget.onClose != null)
          IconButton(
            onPressed: widget.onClose,
            icon: Icon(Icons.close, color: colors.iconSecondary),
            tooltip: 'Cerrar',
            visualDensity: VisualDensity.compact,
          ),
      ],
    );
  }

  Widget _buildSuggestions() {
    final suggestions = _suggestions;

    return Wrap(
      spacing: TmSpacing.xs,
      runSpacing: TmSpacing.xs,
      children: [
        TmButton(
          label: widget.exactLabel,
          variant: TmButtonVariant.outlined,
          size: TmButtonSize.small,
          onPressed: () => _setReceived(widget.total),
        ),
        for (final amount in suggestions)
          TmButton(
            label: _format(amount),
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            onPressed: () => _setReceived(amount),
          ),
      ],
    );
  }

  Widget _buildKeypad() {
    return TmNumericKeypad(
      decimal: widget.allowDecimals,
      onKey: _onKey,
      onBackspace: _onBackspace,
      onClear: () => _receivedController.clear(),
    );
  }

  Widget _buildChange() {
    final change = _change;
    if (change == null) {
      return const SizedBox.shrink();
    }
    final isChange = change >= 0;

    return TmPaymentSummary(
      totalLabel: isChange ? widget.changeLabel : widget.remainingLabel,
      totalValue: _format(change.abs()),
    );
  }

  Widget _buildActions() {
    if (widget.footer != null) {
      return widget.footer!;
    }

    return Row(
      children: [
        Expanded(
          child: TmButton(label: widget.cancelLabel, variant: TmButtonVariant.outlined, onPressed: widget.onCancel),
        ),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: TmButton(label: widget.confirmLabel, onPressed: _isValid ? _confirm : null),
        ),
      ],
    );
  }
}
