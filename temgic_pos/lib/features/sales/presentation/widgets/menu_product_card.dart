import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Variantes de [MenuProductCard].
enum MenuProductCardVariant {
  /// Vista menú / selección: nombre + precio unitario y control de cantidad
  /// tipo cápsula cuando hay selección.
  menu,

  /// Vista carrito: borde del primario, total calculado y acciones laterales
  /// sobre fondo blanco.
  cart,
}

/// Card de producto de menú con control de cantidad (Vender).
///
/// Es **controlado**: recibe [quantity] y notifica cambios con
/// [onQuantityChanged]. La app formatea los precios con [formatPrice].
///
/// ## Variante [MenuProductCardVariant.menu]
/// - **Inactivo** (`quantity == 0`): fondo claro, nombre + precio unitario y
///   un botón cuadrado `+`.
/// - **Activo** (`quantity > 0`): fondo del color activo y el selector
///   `TmQuantitySelector` en cápsula (`pill`).
///
/// ## Variante [MenuProductCardVariant.cart]
/// Card extendida con borde del primario. Zona de información con el color
/// activo, dividida en tres columnas de igual peso (nombre, selector de
/// cantidad y total `unitPrice * quantity`), y una zona blanca a la derecha
/// para hasta dos [actions].
///
/// ## Ejemplo:
/// ```dart
/// MenuProductCard(
///   title: 'Hamburguesa clásica',
///   unitPrice: 17000,
///   quantity: 2,
///   formatPrice: (value) => '\$ ${value.toStringAsFixed(0)}',
///   onQuantityChanged: (q) {},
/// )
/// ```
class MenuProductCard extends StatelessWidget {
  /// Crea el [MenuProductCard].
  const new({
    required this.title,
    required this.unitPrice,
    required this.quantity,
    this.variant = MenuProductCardVariant.menu,
    this.onQuantityChanged,
    this.formatPrice,
    this.actions = const [],
    this.min = 0,
    this.max = 99,
    this.step = 1,
    this.radius = TmRadius.md,
    this.width,
    this.backgroundColor,
    this.activeColor,
    super.key,
  }) : assert(min >= 0, 'min debe ser >= 0'),
       assert(max >= min, 'max debe ser >= min'),
       assert(step > 0, 'step debe ser > 0');

  /// Nombre del producto.
  final String title;

  /// Precio unitario (la app lo formatea con [formatPrice]).
  final num unitPrice;

  /// Cantidad actual (controlado). 0 = inactivo en la variante `menu`.
  final num quantity;

  /// Variante visual.
  final MenuProductCardVariant variant;

  /// Callback al cambiar la cantidad.
  final ValueChanged<num>? onQuantityChanged;

  /// Formateador de precio. Si es null, usa `toString()`.
  final String Function(num value)? formatPrice;

  /// Acciones laterales de la variante `cart` (se recomiendan máximo 2).
  final List<Widget> actions;

  /// Cantidad mínima.
  final num min;

  /// Cantidad máxima.
  final num max;

  /// Incremento por paso.
  final num step;

  /// Radio de las esquinas de la card.
  final double radius;

  /// Ancho de la card.
  final double? width;

  /// Fondo inactivo de la variante `menu` (default `colors.surface`).
  final Color? backgroundColor;

  /// Fondo activo (variante `menu`) y de la zona de información (variante
  /// `cart`). Default `colors.primarySubtle`.
  final Color? activeColor;

  bool get _active => quantity > 0;

  String _format(num value) => formatPrice?.call(value) ?? value.toString();

  void _change(num value) {
    final callback = onQuantityChanged;
    if (callback == null) {
      return;
    }
    callback(value.clamp(min, max));
  }

  @override
  Widget build(BuildContext context) {
    return switch (variant) {
      MenuProductCardVariant.menu => _MenuLayout(card: this),
      MenuProductCardVariant.cart => _CartLayout(card: this),
    };
  }
}

/// Variante `menu`: información del producto + control de cantidad.
class _MenuLayout extends StatelessWidget {
  const new({required this.card});

  final MenuProductCard card;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final onQuantityChanged = card.onQuantityChanged;
    final active = card._active;
    final background = active ? (card.activeColor ?? colors.primarySubtle) : (card.backgroundColor ?? colors.surface);

    return Container(
      width: card.width,
      padding: const EdgeInsets.all(TmSpacing.md),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(card.radius)),
      child: Row(
        children: [
          Expanded(child: _MenuInfo(card: card)),
          const SizedBox(width: TmSpacing.sm),
          if (active)
            TmQuantitySelector(
              value: card.quantity,
              min: card.min,
              max: card.max,
              step: card.step,
              enabled: onQuantityChanged != null,
              onChanged: card._change,
              variant: TmQuantitySelectorVariant.pill,
            )
          else
            TmIconButton(
              icon: Icons.add,
              variant: TmButtonVariant.primary,
              size: TmButtonSize.small,
              onPressed: onQuantityChanged == null ? null : () => card._change(card.quantity + card.step),
            ),
        ],
      ),
    );
  }
}

/// Nombre + precio unitario de la variante `menu`.
class _MenuInfo extends StatelessWidget {
  const new({required this.card});

  final MenuProductCard card;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          card.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 2),
        Text(card._format(card.unitPrice), style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
      ],
    );
  }
}

/// Variante `cart`: zona de información con total + acciones laterales.
class _CartLayout extends StatelessWidget {
  const new({required this.card});

  final MenuProductCard card;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final onQuantityChanged = card.onQuantityChanged;

    return Container(
      width: card.width,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(card.radius)),
      foregroundDecoration: BoxDecoration(
        border: Border.all(color: colors.primary, width: 1.5),
        borderRadius: BorderRadius.circular(card.radius),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ColoredBox(
                color: card.activeColor ?? colors.primarySubtle,
                child: Padding(
                  padding: const EdgeInsets.all(TmSpacing.sm),
                  child: Row(
                    children: [
                      Expanded(child: _CartTitle(card: card)),
                      Expanded(
                        child: Center(
                          child: TmQuantitySelector(
                            value: card.quantity,
                            min: card.min,
                            max: card.max,
                            step: card.step,
                            enabled: onQuantityChanged != null,
                            onChanged: card._change,
                            variant: TmQuantitySelectorVariant.pill,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            card._format(card.unitPrice * card.quantity),
                            style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (card.actions.isNotEmpty) ...[
              Container(width: 1, color: colors.divider),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xs),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < card.actions.length; i++) ...[
                      if (i > 0) const SizedBox(width: TmSpacing.xxs),
                      card.actions[i],
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Nombre del producto en la variante `cart`.
class _CartTitle extends StatelessWidget {
  const new({required this.card});

  final MenuProductCard card;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(
      card.title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: tm.textTheme.bodySemiBold.copyWith(color: tm.colors.textPrimary),
    );
  }
}
