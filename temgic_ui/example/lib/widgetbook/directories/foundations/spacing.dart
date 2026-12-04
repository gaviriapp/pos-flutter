import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final spacingDirectory = WidgetbookComponent(
  name: 'Spacing',
  useCases: [
    WidgetbookUseCase(
      name: 'Scale',
      builder: (context) {
        return const _SpacingScaleView();
      },
    ),
  ],
);

class _SpacingScaleView extends StatelessWidget {
  const _SpacingScaleView();

  @override
  Widget build(BuildContext context) {
    final spacings = {
      'zero': TmSpacing.zero,
      'xxs': TmSpacing.xxs,
      'xs': TmSpacing.xs,
      'sm': TmSpacing.sm,
      'md': TmSpacing.md,
      'lg': TmSpacing.lg,
      'xl': TmSpacing.xl,
      'xxl': TmSpacing.xxl,
      'xxxl': TmSpacing.xxxl,
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: spacings.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 80,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.key,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          '${entry.value.toInt()}px',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: entry.value,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F5D66),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
