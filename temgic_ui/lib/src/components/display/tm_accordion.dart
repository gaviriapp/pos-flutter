import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';

/// Ítem de [TmAccordion].
@immutable
class TmAccordionItem {
  const TmAccordionItem({required this.title, required this.content, this.enabled = true, this.collapsedTrailing});

  /// Título del header
  final String title;

  /// Contenido que se muestra al expandir
  final Widget content;

  /// Si el ítem se puede expandir
  final bool enabled;

  /// Widget opcional a la derecha del título cuando el ítem está colapsado.
  final Widget? collapsedTrailing;
}

/// Secciones expandibles de TEMGIC UI.
///
/// ## Ejemplo:
/// ```dart
/// TmAccordion(
///   initiallyExpanded: {0},
///   items: const [
///     TmAccordionItem(title: 'Detalles', content: Text('...')),
///     TmAccordionItem(title: 'Envío', content: Text('...')),
///   ],
/// )
/// ```
class TmAccordion extends StatefulWidget {
  /// Ítems del acordeón
  final List<TmAccordionItem> items;

  /// Si se pueden expandir varios a la vez
  final bool allowMultiple;

  /// Índices expandidos al inicio
  final Set<int> initiallyExpanded;

  const TmAccordion({super.key, required this.items, this.allowMultiple = false, this.initiallyExpanded = const {}});

  @override
  State<TmAccordion> createState() => _TmAccordionState();
}

class _TmAccordionState extends State<TmAccordion> {
  late final Set<int> _expanded = {...widget.initiallyExpanded};

  void _toggle(int index) {
    setState(() {
      if (_expanded.contains(index)) {
        _expanded.remove(index);
        return;
      }
      if (!widget.allowMultiple) {
        _expanded.clear();
      }
      _expanded.add(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.border),
        borderRadius: BorderRadius.circular(TmRadius.md),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < widget.items.length; i++) ...[
            if (i > 0) Divider(height: 1, color: colors.divider),
            _buildItem(context, i),
          ],
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final item = widget.items[index];
    final expanded = _expanded.contains(index);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: item.enabled ? () => _toggle(index) : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: tm.textTheme.bodySMMedium.copyWith(
                        color: item.enabled ? colors.textPrimary : colors.textDisabled,
                      ),
                    ),
                  ),
                  if (!expanded && item.collapsedTrailing != null) ...[
                    item.collapsedTrailing!,
                    const SizedBox(width: TmSpacing.xs),
                  ],
                  AnimatedRotation(
                    turns: expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: item.enabled ? colors.iconSecondary : colors.iconDisabled,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: expanded
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.md, 0, TmSpacing.md, TmSpacing.md),
                  child: item.content,
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
