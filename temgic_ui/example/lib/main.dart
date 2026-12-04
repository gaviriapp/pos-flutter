import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

import 'widgetbook/directories/buttons.dart';
import 'widgetbook/directories/display.dart';
import 'widgetbook/directories/files.dart';
import 'widgetbook/directories/feedback.dart';
import 'widgetbook/directories/inputs.dart';
import 'widgetbook/directories/layout.dart';
import 'widgetbook/directories/navigation.dart';
import 'widgetbook/directories/overlay.dart';
import 'widgetbook/directories/payment.dart';
import 'widgetbook/directories/search_filters.dart';
import 'widgetbook/directories/selection.dart';
import 'widgetbook/directories/foundations/colors.dart';
import 'widgetbook/directories/foundations/radius.dart';
import 'widgetbook/directories/foundations/spacing.dart';
import 'widgetbook/directories/foundations/typography.dart';

void main() => runApp(const TmWidgetbook());

class TmWidgetbook extends StatelessWidget {
  const TmWidgetbook({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      addons: [
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(
              name: 'Temgic Light',
              data: TmTheme.light(fontFamily: 'Lexend'),
            ),
            WidgetbookTheme(
              name: 'Temgic Dark',
              data: TmTheme.dark(fontFamily: 'Lexend'),
            ),
            WidgetbookTheme(
              name: 'Custom Brand',
              data: TmTheme.light(
                fontFamily: 'Lexend',
                colors: TmColorScheme.light().copyWith(
                  primary: const Color(0xFF6C4DF6),
                  primaryHover: const Color(0xFF5A3EE0),
                  primaryPressed: const Color(0xFF4930C7),
                  primarySubtle: const Color(0xFFEDE9FE),
                  borderFocused: const Color(0xFF6C4DF6),
                ),
              ),
            ),
          ],
        ),
        InspectorAddon(),
        ViewportAddon([Viewports.none, ...Viewports.all]),
      ],
      themeMode: ThemeMode.light,
      directories: [
        buttonsDirectory,
        displayDirectory,
        feedbackDirectory,
        filesDirectory,
        inputsDirectory,
        layoutDirectory,
        navigationDirectory,
        overlayDirectory,
        paymentDirectory,
        searchFiltersDirectory,
        selectionDirectory,
        WidgetbookFolder(
          name: 'Foundations',
          children: [
            colorsDirectory,
            radiusDirectory,
            spacingDirectory,
            typographyDirectory,
          ],
        ),
      ],
    );
  }
}
