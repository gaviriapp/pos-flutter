import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../foundations/colors/tm_color_scheme.dart';
import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_sizes.dart';

/// Tamaños de [TmAvatar].
enum TmAvatarSize { small, medium, large }

/// Estados de presencia del [TmAvatar].
enum TmAvatarStatus { online, offline, busy, away }

double _avatarDimension(TmAvatarSize size) {
  return switch (size) {
    TmAvatarSize.small => TmSizes.avatarSm,
    TmAvatarSize.medium => TmSizes.avatarMd,
    TmAvatarSize.large => TmSizes.avatarLg,
  };
}

double _avatarFontSize(TmAvatarSize size) {
  return switch (size) {
    TmAvatarSize.small => 12,
    TmAvatarSize.medium => 14,
    TmAvatarSize.large => 18,
  };
}

double _avatarIconSize(TmAvatarSize size) {
  return switch (size) {
    TmAvatarSize.small => TmSizes.iconSm,
    TmAvatarSize.medium => TmSizes.iconMd,
    TmAvatarSize.large => TmSizes.iconLg,
  };
}

double _avatarStatusSize(TmAvatarSize size) {
  return switch (size) {
    TmAvatarSize.small => 8,
    TmAvatarSize.medium => 10,
    TmAvatarSize.large => 14,
  };
}

Color _avatarStatusColor(TmColorScheme colors, TmAvatarStatus status) {
  return switch (status) {
    TmAvatarStatus.online => colors.success,
    TmAvatarStatus.offline => colors.iconTertiary,
    TmAvatarStatus.busy => colors.error,
    TmAvatarStatus.away => colors.warning,
  };
}

/// Avatar de TEMGIC UI.
///
/// Muestra una imagen, iniciales o un ícono (en ese orden de prioridad) y
/// opcionalmente un punto de estado.
///
/// El tamaño sale de [size], pero [dimension] permite fijar un diámetro exacto
/// (ej. un logo de 100px) escalando el contenido proporcionalmente.
///
/// ## Ejemplos:
/// ```dart
/// TmAvatar(imageUrl: 'https://...', size: TmAvatarSize.large)
/// TmAvatar(assetName: 'assets/images/logo.webp', dimension: 100)
/// TmAvatar(initials: 'JD', status: TmAvatarStatus.online)
/// TmAvatar(icon: Icons.storefront_outlined, dimension: 100)
/// ```
class TmAvatar extends StatelessWidget {
  /// URL de la imagen (tiene prioridad sobre [assetName] e initials/icon)
  final String? imageUrl;

  /// Ruta de un asset local (ej. `assets/images/logo.webp`). Se usa si no hay
  /// [imageUrl].
  final String? assetName;

  /// Iniciales a mostrar si no hay imagen
  final String? initials;

  /// Ícono a mostrar si no hay imagen ni iniciales
  final IconData? icon;

  /// Tamaño del avatar
  final TmAvatarSize size;

  /// Diámetro exacto en px. Si se define, sobreescribe la dimensión de [size]
  /// y escala el contenido (iniciales/ícono/punto de estado) proporcionalmente.
  final double? dimension;

  /// Punto de estado opcional
  final TmAvatarStatus? status;

  /// Color de fondo (por defecto `primarySubtle`)
  final Color? backgroundColor;

  /// Color del contenido (por defecto `primary`)
  final Color? foregroundColor;

  const TmAvatar({
    super.key,
    this.imageUrl,
    this.assetName,
    this.initials,
    this.icon,
    this.size = TmAvatarSize.medium,
    this.dimension,
    this.status,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final baseDimension = _avatarDimension(size);
    final diameter = dimension ?? baseDimension;
    final scale = diameter / baseDimension;
    final background = backgroundColor ?? colors.primarySubtle;
    final foreground = foregroundColor ?? colors.primary;

    final trimmedInitials = initials?.trim() ?? '';
    final fallback = trimmedInitials.isNotEmpty
        ? Text(
            trimmedInitials.substring(0, math.min(2, trimmedInitials.length)).toUpperCase(),
            style: tm.textTheme.bodySMMedium.copyWith(fontSize: _avatarFontSize(size) * scale, color: foreground),
          )
        : Icon(icon ?? Icons.person, size: _avatarIconSize(size) * scale, color: foreground);

    final avatar = Container(
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: imageUrl != null
          ? Image.network(
              imageUrl!,
              width: diameter,
              height: diameter,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback,
            )
          : assetName != null
          ? Image.asset(
              assetName!,
              width: diameter,
              height: diameter,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => fallback,
            )
          : fallback,
    );

    if (status == null) {
      return avatar;
    }

    final dotSize = _avatarStatusSize(size) * scale;

    return SizedBox(
      width: diameter,
      height: diameter,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(
                color: _avatarStatusColor(colors, status!),
                shape: BoxShape.circle,
                border: Border.all(color: colors.surface, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Grupo de avatares apilados de TEMGIC UI.
///
/// Muestra hasta [max] avatares y un contador `+N` si hay más.
///
/// ## Ejemplo:
/// ```dart
/// TmAvatarGroup(
///   avatars: const [
///     TmAvatar(initials: 'JD'),
///     TmAvatar(initials: 'MP'),
///     TmAvatar(initials: 'AL'),
///     TmAvatar(initials: 'RC'),
///   ],
///   max: 3,
/// )
/// ```
class TmAvatarGroup extends StatelessWidget {
  /// Avatares a mostrar
  final List<TmAvatar> avatars;

  /// Tamaño de los avatares
  final TmAvatarSize size;

  /// Máximo de avatares visibles antes del contador
  final int max;

  /// Solape entre avatares (por defecto 30% del tamaño)
  final double? overlap;

  const TmAvatarGroup({super.key, required this.avatars, this.size = TmAvatarSize.medium, this.max = 3, this.overlap});

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;
    final dimension = _avatarDimension(size);
    final overlapPx = overlap ?? dimension * 0.3;
    final step = dimension - overlapPx;

    final visible = avatars.take(max).toList();
    final remaining = avatars.length - visible.length;
    final total = visible.length + (remaining > 0 ? 1 : 0);
    final totalWidth = total == 0 ? 0.0 : dimension + (total - 1) * step;

    return SizedBox(
      width: totalWidth,
      height: dimension,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (var i = 0; i < visible.length; i++)
            Positioned(
              left: i * step,
              child: _BorderedAvatar(color: colors.surface, child: visible[i]),
            ),
          if (remaining > 0)
            Positioned(
              left: visible.length * step,
              child: _BorderedAvatar(
                color: colors.surface,
                child: TmAvatar(
                  initials: '+$remaining',
                  size: size,
                  backgroundColor: colors.surfaceVariant,
                  foregroundColor: colors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _BorderedAvatar extends StatelessWidget {
  const _BorderedAvatar({required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
      ),
      child: child,
    );
  }
}
