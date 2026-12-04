import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final layoutDirectory = WidgetbookComponent(
  name: 'Layout',
  useCases: [
    WidgetbookUseCase(
      name: 'Page (Root)',
      builder: (context) {
        final showAppBar = context.knobs.boolean(
          label: 'AppBar',
          initialValue: true,
        );
        final scrollable = context.knobs.boolean(
          label: 'Scrollable',
          initialValue: true,
        );

        return TmPage(
          appBar: showAppBar ? AppBar(title: const Text('Página raíz')) : null,
          scrollable: scrollable,
          child: const _DemoContent(),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Page (Content)',
      builder: (context) => const _ShellExample(),
    ),
    WidgetbookUseCase(
      name: 'Section',
      builder: (context) {
        final title = context.knobs.stringOrNull(
          label: 'Title',
          initialValue: 'Datos personales',
        );
        final subtitle = context.knobs.stringOrNull(
          label: 'Subtitle',
          initialValue: 'Información básica del usuario',
        );
        final showTrailing = context.knobs.boolean(
          label: 'Trailing',
          initialValue: true,
        );

        return Padding(
          padding: const EdgeInsets.all(24),
          child: TmSection(
            title: title?.isEmpty ?? true ? null : title,
            subtitle: subtitle?.isEmpty ?? true ? null : subtitle,
            trailing: showTrailing
                ? TextButton(onPressed: () {}, child: const Text('Editar'))
                : null,
            child: const _DemoContent(),
          ),
        );
      },
    ),
  ],
);

class _DemoContent extends StatelessWidget {
  const _DemoContent();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PlaceholderBox(height: 120, label: 'Contenido 1'),
        SizedBox(height: 16),
        _PlaceholderBox(height: 120, label: 'Contenido 2'),
        SizedBox(height: 16),
        _PlaceholderBox(height: 120, label: 'Contenido 3'),
      ],
    );
  }
}

class _PlaceholderBox extends StatelessWidget {
  const _PlaceholderBox({required this.height, required this.label});

  final double height;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Container(
      height: height,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tm.colors.surfaceVariant,
        borderRadius: BorderRadius.circular(TmRadius.md),
        border: Border.all(color: tm.colors.borderSubtle),
      ),
      child: Text(
        label,
        style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
      ),
    );
  }
}

class _ShellExample extends StatelessWidget {
  const _ShellExample();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.surfaceVariant,
      body: TmPage.content(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Página dentro de un shell',
              style: tm.textTheme.subheadingSM.copyWith(
                color: tm.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'El Scaffold y el bottom bar los provee el shell; '
              'TmPage.content no los agrega.',
              style: tm.textTheme.bodySM.copyWith(
                color: tm.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            const _DemoContent(),
          ],
        ),
      ),
      bottomNavigationBar: TmBottomBar(
        items: const [
          TmNavigationItem(label: 'Inicio', icon: Icons.home),
          TmNavigationItem(label: 'Cuenta', icon: Icons.person),
          TmNavigationItem(label: 'Ajustes', icon: Icons.settings),
        ],
        onTap: (_) {},
      ),
    );
  }
}
