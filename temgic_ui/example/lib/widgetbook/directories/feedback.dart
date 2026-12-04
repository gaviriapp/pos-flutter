import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final feedbackDirectory = WidgetbookComponent(
  name: 'Feedback',
  useCases: [
    WidgetbookUseCase(
      name: 'Loading Overlay',
      builder: (context) {
        final tm = TmTheme.of(context);

        final useBlur = context.knobs.boolean(
          label: 'Use Blur',
          initialValue: false,
        );
        final hasMessage = context.knobs.boolean(
          label: 'Show Message',
          initialValue: true,
        );
        final message = hasMessage
            ? context.knobs.string(
                label: 'Message',
                initialValue: 'Cargando...',
              )
            : null;
        final overlayColorType = context.knobs.object.dropdown(
          label: 'Overlay Color',
          options: const ['Black', 'White', 'Primary'],
        );
        final overlayColor = overlayColorType == 'Black'
            ? Colors.black
            : overlayColorType == 'White'
            ? Colors.white
            : tm.colors.primary;
        final overlayOpacity = context.knobs.double.slider(
          label: 'Overlay Opacity',
          initialValue: 0.5,
          min: 0.0,
          max: 1.0,
        );
        final progressColorType = context.knobs.object.dropdown(
          label: 'Progress Color',
          options: const ['Primary', 'Secondary', 'White'],
        );
        final progressColor = progressColorType == 'Primary'
            ? tm.colors.primary
            : progressColorType == 'Secondary'
            ? tm.colors.secondary
            : Colors.white;
        final blurRadius = useBlur
            ? context.knobs.double.slider(
                label: 'Blur Radius',
                initialValue: 10.0,
                min: 0.0,
                max: 30.0,
              )
            : 10.0;

        return Stack(
          children: [
            _DemoScreen(),
            TmLoadingOverlay(
              useBlur: useBlur,
              overlayColor: overlayColor,
              overlayOpacity: overlayOpacity,
              progressColor: progressColor,
              message: message?.isEmpty ?? true ? null : message,
              blurRadius: blurRadius,
            ),
          ],
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Loading',
      builder: (context) {
        final size = context.knobs.object.dropdown(
          label: 'Size',
          options: TmLoadingSize.values,
          initialOption: TmLoadingSize.medium,
          labelBuilder: (value) => switch (value) {
            TmLoadingSize.small => 'Small',
            TmLoadingSize.medium => 'Medium',
            TmLoadingSize.large => 'Large',
          },
        );
        final message = context.knobs.stringOrNull(
          label: 'Message',
          initialValue: 'Cargando datos...',
        );

        return _Preview(
          child: TmLoading(
            size: size,
            message: message?.isEmpty ?? true ? null : message,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Empty State',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Sin pedidos',
        );
        final description = context.knobs.stringOrNull(
          label: 'Description',
          initialValue: 'Cuando recibas pedidos aparecerán aquí.',
        );
        final showIcon = context.knobs.boolean(
          label: 'Icon',
          initialValue: true,
        );
        final showAction = context.knobs.boolean(
          label: 'Action',
          initialValue: true,
        );

        return _Preview(
          child: TmEmptyState(
            icon: showIcon ? Icons.inbox_outlined : null,
            title: title.isEmpty ? 'Sin resultados' : title,
            description: description?.isEmpty ?? true ? null : description,
            action: showAction
                ? TmButton(
                    label: 'Actualizar',
                    variant: TmButtonVariant.outlined,
                    onPressed: () {},
                  )
                : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Error State',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'No pudimos cargar los datos',
        );
        final description = context.knobs.stringOrNull(
          label: 'Description',
          initialValue: 'Revisa tu conexión e intenta de nuevo.',
        );
        final showRetry = context.knobs.boolean(
          label: 'Retry',
          initialValue: true,
        );

        return _Preview(
          child: TmErrorState(
            title: title.isEmpty ? 'Algo salió mal' : title,
            description: description?.isEmpty ?? true ? null : description,
            onRetry: showRetry ? () {} : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Banner',
      builder: (context) {
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmBannerVariant.values,
          initialOption: TmBannerVariant.warning,
          labelBuilder: (value) => switch (value) {
            TmBannerVariant.info => 'Info',
            TmBannerVariant.success => 'Success',
            TmBannerVariant.warning => 'Warning',
            TmBannerVariant.error => 'Error',
          },
        );
        final title = context.knobs.stringOrNull(
          label: 'Title',
          initialValue: 'Tu sesión expira pronto',
        );
        final message = context.knobs.string(
          label: 'Message',
          initialValue: 'Tu sesión expira en 5 minutos.',
        );
        final showAction = context.knobs.boolean(
          label: 'Action',
          initialValue: true,
        );
        final dismissible = context.knobs.boolean(
          label: 'Dismissible',
          initialValue: true,
        );

        return _Preview(
          wide: true,
          child: TmBanner(
            variant: variant,
            title: title?.isEmpty ?? true ? null : title,
            message: message.isEmpty ? 'Mensaje del banner' : message,
            actionLabel: showAction ? 'Renovar' : null,
            onAction: showAction ? () {} : null,
            onDismiss: dismissible ? () {} : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Progress Bar',
      builder: (context) {
        final indeterminate = context.knobs.boolean(
          label: 'Indeterminate',
          initialValue: false,
        );
        final value = indeterminate
            ? null
            : context.knobs.double.slider(
                label: 'Value',
                initialValue: 0.6,
                min: 0.0,
                max: 1.0,
              );

        return _Preview(wide: true, child: TmProgressBar(value: value));
      },
    ),
    WidgetbookUseCase(
      name: 'Steps',
      builder: (context) {
        final currentStep = context.knobs.int.slider(
          label: 'Current Step',
          initialValue: 1,
          min: 0,
          max: 2,
        );
        final orientation = context.knobs.object.dropdown(
          label: 'Orientation',
          options: const [Axis.horizontal, Axis.vertical],
          initialOption: Axis.horizontal,
          labelBuilder: (axis) =>
              axis == Axis.horizontal ? 'Horizontal' : 'Vertical',
        );
        final showStepCount = context.knobs.boolean(
          label: 'Step Count',
          initialValue: true,
        );

        return _Preview(
          child: TmSteps(
            currentStep: currentStep,
            orientation: orientation,
            showStepCount: showStepCount,
            steps: const [
              TmStep(label: 'Datos'),
              TmStep(label: 'Pago'),
              TmStep(label: 'Confirmación'),
            ],
          ),
        );
      },
    ),
  ],
);

class _Preview extends StatelessWidget {
  const _Preview({required this.child, this.wide = false});

  final Widget child;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: wide ? 720 : 420),
          child: child,
        ),
      ),
    );
  }
}

class _DemoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Scaffold(
      backgroundColor: tm.colors.background,
      appBar: AppBar(
        backgroundColor: tm.colors.primary,
        foregroundColor: tm.colors.onPrimary,
        title: const Text('Demo Screen'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contenido de ejemplo',
              style: tm.textTheme.subheadingLG.copyWith(
                color: tm.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Este es el contenido que está debajo del loading overlay. '
              'Con el blur activado se verá desenfocado; sin blur, solo '
              'oscurecido por el overlay semi-transparente.',
              style: tm.textTheme.bodyRegular.copyWith(
                color: tm.colors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: tm.colors.primarySubtle,
                borderRadius: BorderRadius.circular(TmRadius.md),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.image, size: 64, color: tm.colors.primary),
                    const SizedBox(height: 8),
                    Text(
                      'Imagen de ejemplo',
                      style: tm.textTheme.bodyRegular.copyWith(
                        color: tm.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ...List.generate(
              5,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: tm.colors.border),
                    borderRadius: BorderRadius.circular(TmRadius.sm),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: tm.colors.surfaceVariant,
                          borderRadius: BorderRadius.circular(TmRadius.sm),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Item ${index + 1}',
                              style: tm.textTheme.bodySemiBold.copyWith(
                                color: tm.colors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Descripción del item',
                              style: tm.textTheme.bodySM.copyWith(
                                color: tm.colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
