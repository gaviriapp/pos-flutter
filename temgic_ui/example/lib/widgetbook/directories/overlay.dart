import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final overlayDirectory = WidgetbookComponent(
  name: 'Overlay',
  useCases: [
    WidgetbookUseCase(
      name: 'Dialog',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Eliminar tienda',
        );
        final message = context.knobs.string(
          label: 'Message',
          initialValue: 'Esta acción no se puede deshacer.',
        );
        final danger = context.knobs.boolean(
          label: 'Danger',
          initialValue: true,
        );
        final barrierDismissible = context.knobs.boolean(
          label: 'Barrier Dismissible',
          initialValue: true,
        );

        return _DialogDemo(
          title: title.isEmpty ? 'Título' : title,
          message: message.isEmpty ? null : message,
          danger: danger,
          barrierDismissible: barrierDismissible,
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Bottom Sheet',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Acciones',
        );

        return _BottomSheetDemo(title: title.isEmpty ? 'Sheet' : title);
      },
    ),
    WidgetbookUseCase(
      name: 'Popup Menu',
      builder: (context) {
        final withDanger = context.knobs.boolean(
          label: 'Danger Item',
          initialValue: true,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );

        return _PopupMenuDemo(withDanger: withDanger, enabled: enabled);
      },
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

class _ResultText extends StatelessWidget {
  const _ResultText({required this.result});

  final String? result;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(
      result == null ? 'Sin resultado todavía' : 'Resultado: $result',
      style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
    );
  }
}

class _DialogDemo extends StatefulWidget {
  const _DialogDemo({
    required this.title,
    required this.message,
    required this.danger,
    required this.barrierDismissible,
  });

  final String title;
  final String? message;
  final bool danger;
  final bool barrierDismissible;

  @override
  State<_DialogDemo> createState() => _DialogDemoState();
}

class _DialogDemoState extends State<_DialogDemo> {
  String? _result;

  Future<void> _open() async {
    final confirmed = await TmDialog.confirm(
      context,
      title: widget.title,
      message: widget.message,
      confirmLabel: widget.danger ? 'Eliminar' : 'Confirmar',
      danger: widget.danger,
      barrierDismissible: widget.barrierDismissible,
    );

    if (!mounted) return;
    setState(() => _result = confirmed ? 'confirmado' : 'cancelado');
  }

  @override
  Widget build(BuildContext context) {
    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TmButton(
            label: 'Abrir confirmación',
            variant: widget.danger
                ? TmButtonVariant.danger
                : TmButtonVariant.primary,
            onPressed: _open,
          ),
          const SizedBox(height: 16),
          _ResultText(result: _result),
        ],
      ),
    );
  }
}

class _BottomSheetDemo extends StatefulWidget {
  const _BottomSheetDemo({required this.title});

  final String title;

  @override
  State<_BottomSheetDemo> createState() => _BottomSheetDemoState();
}

class _BottomSheetDemoState extends State<_BottomSheetDemo> {
  String? _result;

  Future<void> _openActions() async {
    final result = await TmBottomSheet.actions<String>(
      context,
      title: widget.title,
      actions: const [
        TmSheetAction(
          value: 'edit',
          label: 'Editar',
          icon: Icons.edit_outlined,
        ),
        TmSheetAction(
          value: 'duplicate',
          label: 'Duplicar',
          icon: Icons.copy_outlined,
        ),
        TmSheetAction(
          value: 'delete',
          label: 'Eliminar',
          icon: Icons.delete_outline,
          danger: true,
        ),
        TmSheetAction(
          value: 'disabled',
          label: 'Deshabilitada',
          enabled: false,
        ),
      ],
    );

    if (!mounted) return;
    setState(() => _result = result);
  }

  Future<void> _openContent() async {
    final tm = TmTheme.of(context);

    final result = await TmBottomSheet.show<String>(
      context,
      title: widget.title,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inbox_outlined, size: 48, color: tm.colors.primary),
            const SizedBox(height: 16),
            Text(
              'Contenido libre dentro del bottom sheet',
              textAlign: TextAlign.center,
              style: tm.textTheme.bodySM.copyWith(
                color: tm.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            TmButton(
              label: 'Confirmar',
              width: double.infinity,
              onPressed: () => Navigator.of(context).pop('contenido'),
            ),
          ],
        ),
      ),
    );

    if (!mounted) return;
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) {
    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TmButton(label: 'Contenido', onPressed: _openContent),
              const SizedBox(width: 12),
              TmButton(
                label: 'Acciones',
                variant: TmButtonVariant.outlined,
                onPressed: _openActions,
              ),
            ],
          ),
          const SizedBox(height: 16),
          _ResultText(result: _result),
        ],
      ),
    );
  }
}

class _PopupMenuDemo extends StatefulWidget {
  const _PopupMenuDemo({required this.withDanger, required this.enabled});

  final bool withDanger;
  final bool enabled;

  @override
  State<_PopupMenuDemo> createState() => _PopupMenuDemoState();
}

class _PopupMenuDemoState extends State<_PopupMenuDemo> {
  String? _result;

  @override
  Widget build(BuildContext context) {
    return _Preview(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TmPopupMenuButton<String>(
            enabled: widget.enabled,
            onSelected: (value) => setState(() => _result = value),
            tooltip: 'Acciones',
            items: [
              const TmMenuItem(
                value: 'edit',
                label: 'Editar',
                icon: Icons.edit_outlined,
              ),
              const TmMenuItem(
                value: 'duplicate',
                label: 'Duplicar',
                icon: Icons.copy_outlined,
              ),
              const TmMenuItem(
                value: 'disabled',
                label: 'Deshabilitada',
                enabled: false,
              ),
              if (widget.withDanger)
                const TmMenuItem(
                  value: 'delete',
                  label: 'Eliminar',
                  icon: Icons.delete_outline,
                  danger: true,
                ),
            ],
          ),
          const SizedBox(height: 16),
          _ResultText(result: _result),
        ],
      ),
    );
  }
}
