import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final colorsDirectory = WidgetbookComponent(
  name: 'Colors',
  useCases: [
    WidgetbookUseCase(
      name: 'Color Scales',
      builder: (context) {
        return const _ColorScalesView();
      },
    ),
    WidgetbookUseCase(
      name: 'Semantic Colors',
      builder: (context) {
        return const _SemanticColorsView();
      },
    ),
  ],
);

// ========== VISTA DE ESCALAS DE COLORES ==========

class _ColorScalesView extends StatelessWidget {
  const _ColorScalesView();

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
              'Color Scales',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Sistema de colores con variantes 100-900 para consistencia visual',
              style: TextStyle(fontSize: 16, color: Color(0xFF757575)),
            ),
            const SizedBox(height: 32),
            _buildColorScale(
              title: 'Primary',
              subtitle: 'Verde Temgic - Acciones principales y marca',
              colors: const [
                ('100', TmColors.primary100),
                ('200', TmColors.primary200),
                ('300', TmColors.primary300),
                ('400', TmColors.primary400),
                ('500', TmColors.primary500),
                ('600', TmColors.primary600),
                ('700', TmColors.primary700),
                ('800', TmColors.primary800),
                ('900', TmColors.primary900),
              ],
            ),
            const SizedBox(height: 32),
            _buildColorScale(
              title: 'Grey',
              subtitle: 'Neutros - Texto, fondos y bordes',
              colors: const [
                ('100', TmColors.grey100),
                ('200', TmColors.grey200),
                ('300', TmColors.grey300),
                ('400', TmColors.grey400),
                ('500', TmColors.grey500),
                ('600', TmColors.grey600),
                ('700', TmColors.grey700),
                ('800', TmColors.grey800),
                ('900', TmColors.grey900),
              ],
            ),
            const SizedBox(height: 32),
            _buildColorScale(
              title: 'Error',
              subtitle: 'Rojo - Estados de error y alertas',
              colors: const [
                ('100', TmColors.error100),
                ('200', TmColors.error200),
                ('300', TmColors.error300),
                ('400', TmColors.error400),
                ('500', TmColors.error500),
                ('600', TmColors.error600),
                ('700', TmColors.error700),
                ('800', TmColors.error800),
                ('900', TmColors.error900),
              ],
            ),
            const SizedBox(height: 32),
            _buildColorScale(
              title: 'Secondary',
              subtitle: 'Azul - Acciones secundarias',
              colors: const [
                ('100', TmColors.secondary100),
                ('200', TmColors.secondary200),
                ('300', TmColors.secondary300),
                ('400', TmColors.secondary400),
                ('500', TmColors.secondary500),
                ('600', TmColors.secondary600),
                ('700', TmColors.secondary700),
                ('800', TmColors.secondary800),
                ('900', TmColors.secondary900),
              ],
            ),
            const SizedBox(height: 32),
            _buildColorScale(
              title: 'Success',
              subtitle: 'Verde - Estados de éxito',
              colors: const [
                ('100', TmColors.success100),
                ('200', TmColors.success200),
                ('300', TmColors.success300),
                ('400', TmColors.success400),
                ('500', TmColors.success500),
                ('600', TmColors.success600),
                ('700', TmColors.success700),
                ('800', TmColors.success800),
                ('900', TmColors.success900),
              ],
            ),
            const SizedBox(height: 32),
            _buildColorScale(
              title: 'Warning',
              subtitle: 'Amarillo/Naranja - Advertencias',
              colors: const [
                ('100', TmColors.warning100),
                ('200', TmColors.warning200),
                ('300', TmColors.warning300),
                ('400', TmColors.warning400),
                ('500', TmColors.warning500),
                ('600', TmColors.warning600),
                ('700', TmColors.warning700),
                ('800', TmColors.warning800),
                ('900', TmColors.warning900),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorScale({
    required String title,
    required String subtitle,
    required List<(String, Color)> colors,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212121),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 14, color: Color(0xFF757575)),
        ),
        const SizedBox(height: 16),
        Row(
          children: colors.map((item) {
            final (weight, color) = item;
            return Expanded(
              child: _ColorScaleTile(weight: weight, color: color),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ColorScaleTile extends StatelessWidget {
  final String weight;
  final Color color;

  const _ColorScaleTile({required this.weight, required this.color});

  @override
  Widget build(BuildContext context) {
    final isLight = color.computeLuminance() > 0.5;
    final textColor = isLight ? Colors.black87 : Colors.white;

    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.black12, width: 0.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weight,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () {
              final hex = _colorToHex(color);
              Clipboard.setData(ClipboardData(text: hex));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Copiado: $hex'),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Text(
              _colorToHex(color),
              style: TextStyle(
                fontSize: 11,
                color: textColor.withValues(alpha: 0.8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
  }
}

// ========== VISTA DE COLORES SEMÁNTICOS ==========

class _SemanticColorsView extends StatelessWidget {
  const _SemanticColorsView();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.surfaceVariant,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Semantic Colors',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: tm.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Colores con propósito semántico del tema activo',
              style: TextStyle(fontSize: 16, color: tm.colors.textSecondary),
            ),
            const SizedBox(height: 32),
            _buildSemanticSection(
              title: 'Primary Actions',
              colors: [
                ('primary', tm.colors.primary, 'Acción principal'),
                ('primaryHover', tm.colors.primaryHover, 'Hover'),
                ('primaryPressed', tm.colors.primaryPressed, 'Pressed'),
                ('primaryDisabled', tm.colors.primaryDisabled, 'Disabled'),
                ('primarySubtle', tm.colors.primarySubtle, 'Fondo sutil'),
                ('onPrimary', tm.colors.onPrimary, 'Texto sobre primario'),
              ],
            ),
            const SizedBox(height: 32),
            _buildSemanticSection(
              title: 'Error States',
              colors: [
                ('error', tm.colors.error, 'Error principal'),
                ('errorHover', tm.colors.errorHover, 'Hover'),
                ('errorPressed', tm.colors.errorPressed, 'Pressed'),
                ('errorSubtle', tm.colors.errorSubtle, 'Fondo sutil'),
                ('onError', tm.colors.onError, 'Texto sobre error'),
              ],
            ),
            const SizedBox(height: 32),
            _buildSemanticSection(
              title: 'Success States',
              colors: [
                ('success', tm.colors.success, 'Éxito principal'),
                ('successHover', tm.colors.successHover, 'Hover'),
                ('successSubtle', tm.colors.successSubtle, 'Fondo sutil'),
                ('onSuccess', tm.colors.onSuccess, 'Texto sobre éxito'),
              ],
            ),
            const SizedBox(height: 32),
            _buildSemanticSection(
              title: 'Text Colors',
              colors: [
                ('textPrimary', tm.colors.textPrimary, 'Texto principal'),
                ('textSecondary', tm.colors.textSecondary, 'Texto secundario'),
                ('textTertiary', tm.colors.textTertiary, 'Texto terciario'),
                ('textDisabled', tm.colors.textDisabled, 'Texto disabled'),
                ('textOnDark', tm.colors.textOnDark, 'Texto sobre oscuro'),
              ],
            ),
            const SizedBox(height: 32),
            _buildSemanticSection(
              title: 'Borders',
              colors: [
                ('border', tm.colors.border, 'Borde por defecto'),
                ('borderFocused', tm.colors.borderFocused, 'Borde con foco'),
                ('borderError', tm.colors.borderError, 'Borde de error'),
                ('borderSubtle', tm.colors.borderSubtle, 'Borde sutil'),
                ('divider', tm.colors.divider, 'Divisor'),
              ],
            ),
            const SizedBox(height: 32),
            _buildSemanticSection(
              title: 'Backgrounds',
              colors: [
                ('background', tm.colors.background, 'Fondo principal'),
                ('surface', tm.colors.surface, 'Superficie'),
                (
                  'surfaceVariant',
                  tm.colors.surfaceVariant,
                  'Superficie alternativa',
                ),
                (
                  'surfaceDisabled',
                  tm.colors.surfaceDisabled,
                  'Superficie disabled',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSemanticSection({
    required String title,
    required List<(String, Color, String)> colors,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF212121),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: colors.map((item) {
            final (name, color, description) = item;
            return _SemanticColorCard(
              name: name,
              color: color,
              description: description,
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _SemanticColorCard extends StatelessWidget {
  final String name;
  final Color color;
  final String description;

  const _SemanticColorCard({
    required this.name,
    required this.color,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final hex = _colorToHex(color);
        Clipboard.setData(ClipboardData(text: hex));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copiado: $hex'),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        width: 200,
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
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF212121),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF757575),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _colorToHex(color),
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9E9E9E),
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';
  }
}
