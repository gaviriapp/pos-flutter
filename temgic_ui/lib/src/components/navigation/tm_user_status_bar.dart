import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../../foundations/typography/tm_font_weights.dart';
import '../display/tm_avatar.dart';

/// Variantes de acciones del [TmUserStatusBar].
enum TmUserStatusBarVariant {
  /// Solo el avatar de perfil a la derecha.
  singleAction,

  /// Avatar de perfil + acción secundaria (configuración).
  multiAction,

  /// Icono de usuario simple, sin círculo ni acciones secundarias.
  clean,
}

/// Barra de usuario / perfil de TEMGIC UI.
///
/// Píldora con un indicador de estado a la izquierda, el nombre del usuario al
/// centro y un slot de acciones a la derecha. El color de fondo y del contenido
/// son personalizables para adaptarla al contexto donde se use (ej. píldora
/// blanca con contenido oscuro o guinda con contenido blanco).
///
/// Solo las acciones de la derecha son interactivas: el resto de la píldora
/// (fondo, estado y nombre) no responde a taps. Las acciones por defecto usan
/// [onProfileTap] y [onSettingsTap]; para acciones personalizadas pasa
/// [actions] con los widgets correspondientes.
///
/// ## Ejemplos:
/// ```dart
/// // Guinda con contenido blanco (default).
/// TmUserStatusBar(userName: 'Maximiliano')
///
/// // Múltiples acciones por defecto.
/// TmUserStatusBar(
///   userName: 'Maximiliano',
///   variant: TmUserStatusBarVariant.multiAction,
///   onProfileTap: () {},
///   onSettingsTap: () {},
/// )
///
/// // Píldora clara con contenido oscuro.
/// TmUserStatusBar(
///   userName: 'Maximiliano',
///   backgroundColor: colors.background,
///   foregroundColor: colors.textPrimary,
/// )
/// ```
class TmUserStatusBar extends StatelessWidget {
  /// Crea el [TmUserStatusBar].
  const TmUserStatusBar({
    required this.userName,
    this.statusColor,
    this.variant = TmUserStatusBarVariant.singleAction,
    this.actions,
    this.actionSpacing = TmSpacing.xs,
    this.backgroundColor,
    this.foregroundColor,
    this.onProfileTap,
    this.onSettingsTap,
    super.key,
  });

  /// Nombre del usuario a mostrar.
  final String userName;

  /// Color del indicador de estado. Default `colors.success`.
  final Color? statusColor;

  /// Variante de acciones a la derecha.
  final TmUserStatusBarVariant variant;

  /// Acciones personalizadas a la derecha. Si se pasan, reemplazan a las
  /// acciones por defecto de [variant].
  final List<Widget>? actions;

  /// Separación entre acciones.
  final double actionSpacing;

  /// Fondo de la píldora. Default `colors.primary`.
  final Color? backgroundColor;

  /// Color del nombre y de los iconos. Default `colors.onPrimary`.
  final Color? foregroundColor;

  /// Callback al presionar el avatar de perfil.
  final VoidCallback? onProfileTap;

  /// Callback al presionar la acción de configuración.
  final VoidCallback? onSettingsTap;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final background = backgroundColor ?? colors.primary;
    final foreground = foregroundColor ?? colors.onPrimary;
    final customActions = actions;

    return Material(
      color: background,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: TmSpacing.sm, vertical: TmSpacing.xxs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _StatusDot(color: statusColor ?? colors.success),
            const SizedBox(width: TmSpacing.xs),
            Text(
              userName,
              style: tm.textTheme.bodySemiBold.copyWith(fontWeight: TmFontWeights.bold, color: foreground),
            ),
            if (customActions == null || customActions.isNotEmpty) ...[
              const SizedBox(width: TmSpacing.sm),
              _Actions(
                variant: variant,
                actions: customActions,
                spacing: actionSpacing,
                foregroundColor: foreground,
                onProfileTap: onProfileTap,
                onSettingsTap: onSettingsTap,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Indicador circular de estado.
class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: TmSpacing.xs,
      height: TmSpacing.xs,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

/// Zona de acciones a la derecha de la píldora.
class _Actions extends StatelessWidget {
  const _Actions({
    required this.variant,
    required this.actions,
    required this.spacing,
    required this.foregroundColor,
    required this.onProfileTap,
    required this.onSettingsTap,
  });

  final TmUserStatusBarVariant variant;
  final List<Widget>? actions;
  final double spacing;
  final Color foregroundColor;
  final VoidCallback? onProfileTap;
  final VoidCallback? onSettingsTap;

  List<Widget> get _resolvedActions {
    final customActions = actions;
    if (customActions != null) {
      return customActions;
    }

    return switch (variant) {
      TmUserStatusBarVariant.singleAction => [_ProfileCircle(color: foregroundColor, onTap: onProfileTap)],
      TmUserStatusBarVariant.multiAction => [
        _ProfileCircle(color: foregroundColor, onTap: onProfileTap),
        _PlainIcon(
          icon: Icons.settings_outlined,
          color: foregroundColor,
          tooltip: 'Configuración',
          onTap: onSettingsTap,
        ),
      ],
      TmUserStatusBarVariant.clean => [
        _PlainIcon(icon: Icons.person_outline, color: foregroundColor, tooltip: 'Perfil', onTap: onProfileTap),
      ],
    };
  }

  @override
  Widget build(BuildContext context) {
    final resolved = _resolvedActions;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < resolved.length; index++) ...[
          if (index > 0) SizedBox(width: spacing),
          resolved[index],
        ],
      ],
    );
  }
}

/// Avatar de perfil dentro de un círculo sutil.
class _ProfileCircle extends StatelessWidget {
  const _ProfileCircle({required this.color, required this.onTap});

  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Perfil',
      child: InkResponse(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: TmAvatar(
          icon: Icons.person,
          dimension: TmSizes.avatarSm,
          backgroundColor: color.withValues(alpha: 0.12),
          foregroundColor: color,
        ),
      ),
    );
  }
}

/// Icono simple de acción.
class _PlainIcon extends StatelessWidget {
  const _PlainIcon({required this.icon, required this.color, required this.tooltip, required this.onTap});

  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkResponse(
        onTap: onTap,
        radius: TmSizes.iconLg,
        child: SizedBox(
          width: TmSizes.iconXl,
          height: TmSizes.iconXl,
          child: Icon(icon, size: TmSizes.iconMd, color: color),
        ),
      ),
    );
  }
}
