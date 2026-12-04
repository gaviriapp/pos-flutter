import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final radiusDirectory = WidgetbookComponent(
  name: 'Radius',
  useCases: [
    WidgetbookUseCase(
      name: 'Border Radius',
      builder: (context) {
        return const _RadiusView();
      },
    ),
  ],
);

class _RadiusView extends StatelessWidget {
  const _RadiusView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Border Radius',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Sistema de border radius estandarizado para consistencia visual',
              style: TextStyle(fontSize: 16, color: Color(0xFF757575)),
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 24,
              runSpacing: 24,
              children: const [
                _RadiusCard(
                  name: 'zero',
                  value: TmRadius.zero,
                  pixels: '0px',
                  description: 'Sin borde redondeado',
                ),
                _RadiusCard(
                  name: 'xs',
                  value: TmRadius.xs,
                  pixels: '4px',
                  description: 'Extra small',
                ),
                _RadiusCard(
                  name: 'sm',
                  value: TmRadius.sm,
                  pixels: '8px',
                  description: 'Small - Inputs, chips',
                ),
                _RadiusCard(
                  name: 'md',
                  value: TmRadius.md,
                  pixels: '12px',
                  description: 'Medium - Botones, cards',
                ),
                _RadiusCard(
                  name: 'lg',
                  value: TmRadius.lg,
                  pixels: '16px',
                  description: 'Large - Cards grandes',
                ),
                _RadiusCard(
                  name: 'xl',
                  value: TmRadius.xl,
                  pixels: '28px',
                  description: 'Extra large',
                ),
                _RadiusCard(
                  name: 'xxl',
                  value: TmRadius.xxl,
                  pixels: '32px',
                  description: 'Extra extra large',
                ),
                _RadiusCard(
                  name: 'full',
                  value: TmRadius.full,
                  pixels: '999px',
                  description: 'Círculo completo',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RadiusCard extends StatelessWidget {
  final String name;
  final double value;
  final String pixels;
  final String description;

  const _RadiusCard({
    required this.name,
    required this.value,
    required this.pixels,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: 'TmRadius.$name'));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copiado: TmRadius.$name'),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE0E0E0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preview del radius
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: tm.colors.primary.withValues(alpha: 0.2),
                border: Border.all(color: tm.colors.primary, width: 3),
                borderRadius: BorderRadius.circular(value),
              ),
              child: Center(
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: tm.colors.primary,
                    borderRadius: BorderRadius.circular(value),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Nombre
            Text(
              name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 4),
            // Valor en pixels
            Text(
              pixels,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1EE27F),
              ),
            ),
            const SizedBox(height: 8),
            // Descripción
            Text(
              description,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF757575),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
