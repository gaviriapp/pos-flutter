import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

enum _ButtonIcon { none, add, arrow, star, check, person, delete, settings }

final buttonsDirectory = WidgetbookComponent(
  name: 'Buttons',
  useCases: [
    WidgetbookUseCase(
      name: 'Button',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Guardar',
        );
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmButtonVariant.values,
          initialOption: TmButtonVariant.primary,
          labelBuilder: _variantLabel,
        );
        final size = context.knobs.object.dropdown(
          label: 'Size',
          options: TmButtonSize.values,
          initialOption: TmButtonSize.medium,
          labelBuilder: _sizeLabel,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final loading = context.knobs.boolean(
          label: 'Loading',
          initialValue: false,
        );
        final prefixIcon = _iconFor(
          context.knobs.object.dropdown(
            label: 'Prefix Icon',
            options: _ButtonIcon.values,
            initialOption: _ButtonIcon.none,
            labelBuilder: _iconLabel,
          ),
        );
        final suffixIcon = _iconFor(
          context.knobs.object.dropdown(
            label: 'Suffix Icon',
            options: _ButtonIcon.values,
            initialOption: _ButtonIcon.none,
            labelBuilder: _iconLabel,
          ),
        );
        final widthType = context.knobs.object.dropdown(
          label: 'Width',
          options: const ['Content', 'Fixed 320', 'Full width'],
        );
        final width = widthType == 'Content'
            ? null
            : widthType == 'Fixed 320'
            ? 320.0
            : double.infinity;

        return _Preview(
          child: TmButton(
            label: label.isEmpty ? 'Button' : label,
            variant: variant,
            size: size,
            onPressed: enabled ? () {} : null,
            loading: loading,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            width: width,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Icon Button',
      builder: (context) {
        final icon = context.knobs.object.dropdown(
          label: 'Icon',
          options: _ButtonIcon.values
              .where((i) => i != _ButtonIcon.none)
              .toList(),
          initialOption: _ButtonIcon.add,
          labelBuilder: _iconLabel,
        );
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmButtonVariant.values,
          initialOption: TmButtonVariant.ghost,
          labelBuilder: _variantLabel,
        );
        final size = context.knobs.object.dropdown(
          label: 'Size',
          options: TmButtonSize.values,
          initialOption: TmButtonSize.medium,
          labelBuilder: _sizeLabel,
        );
        final enabled = context.knobs.boolean(
          label: 'Enabled',
          initialValue: true,
        );
        final loading = context.knobs.boolean(
          label: 'Loading',
          initialValue: false,
        );
        final tooltip = context.knobs.stringOrNull(
          label: 'Tooltip',
          initialValue: 'Acción',
        );

        return _Preview(
          child: TmIconButton(
            icon: _iconDataFor(icon),
            variant: variant,
            size: size,
            onPressed: enabled ? () {} : null,
            loading: loading,
            tooltip: tooltip?.isEmpty ?? true ? null : tooltip,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'All States',
      builder: (context) => const _AllStatesView(),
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
      child: Center(child: child),
    );
  }
}

String _variantLabel(TmButtonVariant variant) {
  return switch (variant) {
    TmButtonVariant.primary => 'Primary',
    TmButtonVariant.secondary => 'Secondary',
    TmButtonVariant.outlined => 'Outlined',
    TmButtonVariant.ghost => 'Ghost',
    TmButtonVariant.danger => 'Danger',
  };
}

String _sizeLabel(TmButtonSize size) {
  return switch (size) {
    TmButtonSize.small => 'Small',
    TmButtonSize.medium => 'Medium',
    TmButtonSize.large => 'Large',
  };
}

String _iconLabel(_ButtonIcon icon) {
  return switch (icon) {
    _ButtonIcon.none => 'None',
    _ButtonIcon.add => 'Add',
    _ButtonIcon.arrow => 'Arrow',
    _ButtonIcon.star => 'Star',
    _ButtonIcon.check => 'Check',
    _ButtonIcon.person => 'Person',
    _ButtonIcon.delete => 'Delete',
    _ButtonIcon.settings => 'Settings',
  };
}

Widget? _iconFor(_ButtonIcon icon) {
  final iconData = _iconDataOrNull(icon);
  return iconData == null ? null : Icon(iconData);
}

IconData _iconDataFor(_ButtonIcon icon) =>
    _iconDataOrNull(icon) ?? Icons.circle_outlined;

IconData? _iconDataOrNull(_ButtonIcon icon) {
  return switch (icon) {
    _ButtonIcon.none => null,
    _ButtonIcon.add => Icons.add,
    _ButtonIcon.arrow => Icons.arrow_forward,
    _ButtonIcon.star => Icons.star,
    _ButtonIcon.check => Icons.check,
    _ButtonIcon.person => Icons.person_outline,
    _ButtonIcon.delete => Icons.delete_outline,
    _ButtonIcon.settings => Icons.settings_outlined,
  };
}

class _AllStatesView extends StatelessWidget {
  const _AllStatesView();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Buttons - All States',
              style: tm.textTheme.headingLG.copyWith(
                color: tm.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Variantes, tamaños y estados de TmButton y TmIconButton',
              style: tm.textTheme.bodySM.copyWith(
                color: tm.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            _Section(
              title: 'Variantes',
              description: 'Default, loading y disabled por variante',
              children: TmButtonVariant.values.map((variant) {
                return _Row(
                  label: _variantLabel(variant),
                  children: [
                    TmButton(
                      label: 'Texto botón',
                      variant: variant,
                      onPressed: () {},
                    ),
                    TmButton(
                      label: 'Texto botón',
                      variant: variant,
                      loading: true,
                      onPressed: () {},
                    ),
                    TmButton(
                      label: 'Texto botón',
                      variant: variant,
                      onPressed: null,
                    ),
                  ],
                );
              }).toList(),
            ),
            _Section(
              title: 'Tamaños',
              description: 'Small (36), Medium (48) y Large (56)',
              children: TmButtonSize.values.map((size) {
                return _Row(
                  label: _sizeLabel(size),
                  children: [
                    TmButton(
                      label: 'Texto botón',
                      size: size,
                      onPressed: () {},
                    ),
                    TmButton(
                      label: 'Texto botón',
                      size: size,
                      variant: TmButtonVariant.outlined,
                      onPressed: () {},
                    ),
                    TmButton(
                      label: 'Texto botón',
                      size: size,
                      variant: TmButtonVariant.ghost,
                      onPressed: () {},
                    ),
                  ],
                );
              }).toList(),
            ),
            _Section(
              title: 'Con íconos',
              description: 'Prefix, suffix y ambos',
              children: [
                _Row(
                  label: 'Primary',
                  children: [
                    TmButton(
                      label: 'Agregar',
                      prefixIcon: const Icon(Icons.add),
                      onPressed: () {},
                    ),
                    TmButton(
                      label: 'Siguiente',
                      suffixIcon: const Icon(Icons.arrow_forward),
                      onPressed: () {},
                    ),
                    TmButton(
                      label: 'Favorito',
                      prefixIcon: const Icon(Icons.star),
                      suffixIcon: const Icon(Icons.chevron_right),
                      onPressed: () {},
                    ),
                  ],
                ),
                _Row(
                  label: 'Ghost / Danger',
                  children: [
                    TmButton(
                      label: 'Configurar',
                      variant: TmButtonVariant.ghost,
                      prefixIcon: const Icon(Icons.settings_outlined),
                      onPressed: () {},
                    ),
                    TmButton(
                      label: 'Eliminar',
                      variant: TmButtonVariant.danger,
                      prefixIcon: const Icon(Icons.delete_outline),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
            _Section(
              title: 'Icon Buttons',
              description: 'Variantes y tamaños de TmIconButton',
              children: TmButtonVariant.values.map((variant) {
                return _Row(
                  label: _variantLabel(variant),
                  children: TmButtonSize.values.map((size) {
                    return TmIconButton(
                      icon: Icons.add,
                      variant: variant,
                      size: size,
                      tooltip: '${_variantLabel(variant)} ${_sizeLabel(size)}',
                      onPressed: () {},
                    );
                  }).toList(),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.description,
    required this.children,
  });

  final String title;
  final String description;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: tm.textTheme.subheadingSM.copyWith(
              color: tm.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.children});

  final String label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: tm.textTheme.label.copyWith(color: tm.colors.textTertiary),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: children,
          ),
        ],
      ),
    );
  }
}
