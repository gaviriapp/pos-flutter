import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final typographyDirectory = WidgetbookComponent(
  name: 'Typography',
  useCases: [
    WidgetbookUseCase(
      name: 'Scale',
      builder: (context) {
        return const _TypographyScaleView();
      },
    ),
  ],
);

class _TypographyScaleView extends StatelessWidget {
  const _TypographyScaleView();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final styles = [
      _StyleInfo(
        name: 'Display',
        style: tm.textTheme.display,
        size: '48px',
        weight: 'Bold',
      ),
      _StyleInfo(
        name: 'Heading XL',
        style: tm.textTheme.headingXL,
        size: '32px',
        weight: 'Bold',
      ),
      _StyleInfo(
        name: 'Heading LG',
        style: tm.textTheme.headingLG,
        size: '24px',
        weight: 'SemiBold',
      ),
      _StyleInfo(
        name: 'Subheading LG',
        style: tm.textTheme.subheadingLG,
        size: '20px',
        weight: 'SemiBold',
      ),
      _StyleInfo(
        name: 'Subheading SM',
        style: tm.textTheme.subheadingSM,
        size: '18px',
        weight: 'Medium',
      ),
      _StyleInfo(
        name: 'Body SemiBold',
        style: tm.textTheme.bodySemiBold,
        size: '16px',
        weight: 'SemiBold',
      ),
      _StyleInfo(
        name: 'Body Medium',
        style: tm.textTheme.bodyMedium,
        size: '16px',
        weight: 'Medium',
      ),
      _StyleInfo(
        name: 'Body Regular',
        style: tm.textTheme.bodyRegular,
        size: '16px',
        weight: 'Regular',
      ),
      _StyleInfo(
        name: 'Body SM',
        style: tm.textTheme.bodySM,
        size: '14px',
        weight: 'Regular',
      ),
      _StyleInfo(
        name: 'Label',
        style: tm.textTheme.label,
        size: '12px',
        weight: 'Medium',
      ),
    ];

    return Container(
      color: tm.colors.background,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Typography Scale',
                style: tm.textTheme.headingXL.copyWith(
                  color: tm.colors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Escala del design system; la familia la define cada app '
                '(fontFamily)',
                style: tm.textTheme.bodyRegular.copyWith(
                  color: tm.colors.textSecondary,
                ),
              ),
              const SizedBox(height: 48),
              ...styles.map((styleInfo) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: _StyleRow(styleInfo: styleInfo),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _StyleRow extends StatelessWidget {
  const _StyleRow({required this.styleInfo});

  final _StyleInfo styleInfo;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              styleInfo.name,
              style: tm.textTheme.bodySemiBold.copyWith(
                color: tm.colors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: tm.colors.primarySubtle,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${styleInfo.size} • ${styleInfo.weight}',
                style: tm.textTheme.label.copyWith(color: tm.colors.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'The quick brown fox jumps over the lazy dog',
          style: styleInfo.style.copyWith(color: tm.colors.textPrimary),
        ),
      ],
    );
  }
}

class _StyleInfo {
  const _StyleInfo({
    required this.name,
    required this.style,
    required this.size,
    required this.weight,
  });

  final String name;
  final TextStyle style;
  final String size;
  final String weight;
}
