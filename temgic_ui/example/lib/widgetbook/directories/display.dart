import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';
import 'package:widgetbook/widgetbook.dart';

enum _AvatarContent { image, initials, icon }

final displayDirectory = WidgetbookComponent(
  name: 'Display',
  useCases: [
    WidgetbookUseCase(
      name: 'Card',
      builder: (context) {
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmCardVariant.values,
          initialOption: TmCardVariant.elevated,
          labelBuilder: (value) => switch (value) {
            TmCardVariant.elevated => 'Elevated',
            TmCardVariant.outlined => 'Outlined',
            TmCardVariant.filled => 'Filled',
          },
        );
        final tappable = context.knobs.boolean(
          label: 'On Tap',
          initialValue: false,
        );
        final widthType = context.knobs.object.dropdown(
          label: 'Width',
          options: const ['Content', 'Fixed 320', 'Full width'],
        );
        final width = widthType == 'Content'
            ? null
            : widthType == 'Fixed 320'
            ? 320.0
            : double.infinity;

        return _Preview(
          child: TmCard(
            variant: variant,
            onTap: tappable ? () {} : null,
            width: width,
            child: const _DemoContent(),
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Badge',
      builder: (context) {
        final dot = context.knobs.boolean(label: 'Dot', initialValue: false);
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Activo',
        );
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmBadgeVariant.values,
          initialOption: TmBadgeVariant.success,
          labelBuilder: _badgeVariantLabel,
        );
        final style = context.knobs.object.dropdown(
          label: 'Style',
          options: TmBadgeStyle.values,
          initialOption: TmBadgeStyle.solid,
          labelBuilder: (value) =>
              value == TmBadgeStyle.solid ? 'Solid' : 'Soft',
        );
        final showIcon = context.knobs.boolean(
          label: 'Icon',
          initialValue: false,
        );

        return _Preview(
          child: dot
              ? TmBadge.dot(variant: variant)
              : TmBadge(
                  label: label.isEmpty ? 'Badge' : label,
                  variant: variant,
                  style: style,
                  icon: showIcon ? Icons.check : null,
                ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Tag',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Electrónica',
        );
        final style = context.knobs.object.dropdown(
          label: 'Style',
          options: TmTagStyle.values,
          initialOption: TmTagStyle.soft,
          labelBuilder: (value) =>
              value == TmTagStyle.soft ? 'Soft' : 'Outlined',
        );
        final showIcon = context.knobs.boolean(
          label: 'Icon',
          initialValue: true,
        );
        final removable = context.knobs.boolean(
          label: 'Removable',
          initialValue: false,
        );

        return _Preview(
          child: TmTag(
            label: label.isEmpty ? 'Tag' : label,
            style: style,
            icon: showIcon ? Icons.local_offer_outlined : null,
            onRemove: removable ? () {} : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Avatar',
      builder: (context) {
        final content = context.knobs.object.dropdown(
          label: 'Content',
          options: _AvatarContent.values,
          initialOption: _AvatarContent.initials,
          labelBuilder: (value) => switch (value) {
            _AvatarContent.image => 'Image',
            _AvatarContent.initials => 'Initials',
            _AvatarContent.icon => 'Icon',
          },
        );
        final size = context.knobs.object.dropdown(
          label: 'Size',
          options: TmAvatarSize.values,
          initialOption: TmAvatarSize.medium,
          labelBuilder: _avatarSizeLabel,
        );
        final status = context.knobs.objectOrNull.dropdown<TmAvatarStatus>(
          label: 'Status',
          options: TmAvatarStatus.values,
          defaultToNull: true,
          labelBuilder: (value) => switch (value) {
            TmAvatarStatus.online => 'Online',
            TmAvatarStatus.offline => 'Offline',
            TmAvatarStatus.busy => 'Busy',
            TmAvatarStatus.away => 'Away',
          },
        );

        return _Preview(
          child: TmAvatar(
            imageUrl: content == _AvatarContent.image
                ? 'https://i.pravatar.cc/150?img=12'
                : null,
            initials: content == _AvatarContent.initials ? 'JD' : null,
            icon: content == _AvatarContent.icon
                ? Icons.storefront_outlined
                : null,
            size: size,
            status: status,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Avatar Group',
      builder: (context) {
        final count = context.knobs.int.slider(
          label: 'Count',
          initialValue: 4,
          min: 1,
          max: 6,
        );
        final max = context.knobs.int.slider(
          label: 'Max',
          initialValue: 3,
          min: 1,
          max: 6,
        );
        final size = context.knobs.object.dropdown(
          label: 'Size',
          options: TmAvatarSize.values,
          initialOption: TmAvatarSize.medium,
          labelBuilder: _avatarSizeLabel,
        );

        const names = ['JD', 'MP', 'AL', 'RC', 'SG', 'LN'];

        return _Preview(
          child: TmAvatarGroup(
            size: size,
            max: max,
            avatars: [
              for (var i = 0; i < count; i++)
                TmAvatar(initials: names[i % names.length]),
            ],
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'List Tile',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Tienda Centro',
        );
        final subtitle = context.knobs.stringOrNull(
          label: 'Subtitle',
          initialValue: 'Abierta hasta las 8:00 PM',
        );
        final showLeading = context.knobs.boolean(
          label: 'Leading',
          initialValue: true,
        );
        final showTrailing = context.knobs.boolean(
          label: 'Trailing',
          initialValue: true,
        );
        final selected = context.knobs.boolean(
          label: 'Selected',
          initialValue: false,
        );
        final dense = context.knobs.boolean(
          label: 'Dense',
          initialValue: false,
        );
        final showDivider = context.knobs.boolean(
          label: 'Show Divider',
          initialValue: true,
        );
        final tappable = context.knobs.boolean(
          label: 'On Tap',
          initialValue: true,
        );

        return _Preview(
          child: TmListTile(
            leading: showLeading ? const Icon(Icons.storefront_outlined) : null,
            title: title.isEmpty ? 'Título' : title,
            subtitle: subtitle?.isEmpty ?? true ? null : subtitle,
            trailing: showTrailing ? const Icon(Icons.chevron_right) : null,
            selected: selected,
            dense: dense,
            showDivider: showDivider,
            onTap: tappable ? () {} : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Stat',
      builder: (context) {
        final label = context.knobs.string(
          label: 'Label',
          initialValue: 'Ventas hoy',
        );
        final value = context.knobs.string(
          label: 'Value',
          initialValue: '\$1.2M',
        );
        final delta = context.knobs.stringOrNull(
          label: 'Delta',
          initialValue: '+12%',
        );
        final trend = context.knobs.objectOrNull.dropdown<TmStatTrend>(
          label: 'Trend',
          options: TmStatTrend.values,
          initialOption: TmStatTrend.up,
          labelBuilder: (value) => switch (value) {
            TmStatTrend.up => 'Up',
            TmStatTrend.down => 'Down',
            TmStatTrend.neutral => 'Neutral',
          },
        );
        final helper = context.knobs.stringOrNull(
          label: 'Helper Text',
          initialValue: 'vs ayer',
        );
        final showIcon = context.knobs.boolean(
          label: 'Icon',
          initialValue: true,
        );

        return _Preview(
          child: TmStat(
            label: label.isEmpty ? 'Label' : label,
            value: value.isEmpty ? '0' : value,
            delta: delta?.isEmpty ?? true ? null : delta,
            trend: trend,
            helperText: helper?.isEmpty ?? true ? null : helper,
            icon: showIcon ? Icons.payments_outlined : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Status Card',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Order ID #100084',
        );
        final subtitle = context.knobs.stringOrNull(
          label: 'Subtitle',
          initialValue: 'En sitio',
        );
        final showSubtitleIcon = context.knobs.boolean(
          label: 'Subtitle Icon',
          initialValue: true,
        );
        final highlightLabel = context.knobs.stringOrNull(
          label: 'Highlight Label',
          initialValue: 'Hora del pedido',
        );
        final highlightValue = context.knobs.string(
          label: 'Highlight Value',
          initialValue: 'Confirmado',
        );
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmStatusVariant.values,
          initialOption: TmStatusVariant.info,
          labelBuilder: _statusVariantLabel,
        );
        final highlightDescription = context.knobs.stringOrNull(
          label: 'Highlight Description',
          initialValue: '05/07/2025 | 8:04 PM',
        );
        final footerLeft = context.knobs.stringOrNull(
          label: 'Footer Left',
          initialValue: '2 artículos',
        );
        final footerRight = context.knobs.stringOrNull(
          label: 'Footer Right',
          initialValue: 'En sitio',
        );
        final selected = context.knobs.boolean(
          label: 'Selected',
          initialValue: true,
        );
        final tappable = context.knobs.boolean(
          label: 'On Tap',
          initialValue: true,
        );

        return _Preview(
          child: TmStatusCard(
            title: title.isEmpty ? 'Título' : title,
            subtitle: subtitle?.isEmpty ?? true ? null : subtitle,
            subtitleIcon: showSubtitleIcon
                ? Icons.table_restaurant_outlined
                : null,
            highlightLabel: highlightLabel?.isEmpty ?? true
                ? null
                : highlightLabel,
            highlightValue: highlightValue.isEmpty ? 'Valor' : highlightValue,
            highlightVariant: variant,
            highlightDescription: highlightDescription?.isEmpty ?? true
                ? null
                : highlightDescription,
            footerLeft: footerLeft?.isEmpty ?? true ? null : footerLeft,
            footerRight: footerRight?.isEmpty ?? true ? null : footerRight,
            selected: selected,
            onTap: tappable ? () {} : null,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Selectable Item Card',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Postres',
        );
        final selected = context.knobs.boolean(
          label: 'Selected',
          initialValue: true,
        );
        final dense = context.knobs.boolean(
          label: 'Dense',
          initialValue: false,
        );
        final showIcon = context.knobs.boolean(
          label: 'Icon',
          initialValue: true,
        );
        final tappable = context.knobs.boolean(
          label: 'On Tap',
          initialValue: true,
        );
        final width = context.knobs.double.slider(
          label: 'Width',
          initialValue: 220,
          min: 160,
          max: 320,
        );

        return _Preview(
          child: SizedBox(
            width: width,
            child: TmSelectableItemCard(
              title: title.isEmpty ? 'Categoría' : title,
              icon: showIcon
                  ? Icon(
                      Icons.icecream_outlined,
                      size: dense ? TmSizes.iconLg : TmSizes.iconXl,
                    )
                  : null,
              isSelected: selected,
              dense: dense,
              onTap: tappable ? () {} : null,
            ),
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Product Card',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Crispy Chicken Tenders',
        );
        final description = context.knobs.stringOrNull(
          label: 'Description',
          initialValue: 'Golden fried breast tenders with dip',
        );
        final price = context.knobs.string(
          label: 'Price',
          initialValue: '\$8.00',
        );
        final priceLabel = context.knobs.stringOrNull(
          label: 'Price Label',
          initialValue: 'Precio',
        );
        final showImage = context.knobs.boolean(
          label: 'Image',
          initialValue: true,
        );
        final showBadges = context.knobs.boolean(
          label: 'Badges',
          initialValue: true,
        );
        final showAdd = context.knobs.boolean(
          label: 'Add Button',
          initialValue: true,
        );
        final width = context.knobs.double.slider(
          label: 'Width',
          initialValue: 280,
          min: 200,
          max: 360,
        );

        return _Preview(
          child: TmProductCard(
            title: title.isEmpty ? 'Producto' : title,
            description: description?.isEmpty ?? true ? null : description,
            price: price.isEmpty ? null : price,
            priceLabel: priceLabel?.isEmpty ?? true ? null : priceLabel,
            image: showImage
                ? const Text('🍗', style: TextStyle(fontSize: 48))
                : null,
            badge: showBadges
                ? const TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error)
                : null,
            trailingBadge: showBadges
                ? const TmBadge(label: 'Popular', style: TmBadgeStyle.soft)
                : null,
            onTap: () {},
            onAdd: showAdd ? () {} : null,
            width: width,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Ticket Item',
      builder: (context) {
        final title = context.knobs.string(
          label: 'Title',
          initialValue: 'Crispy Chicken Tenders',
        );
        final variation = context.knobs.stringOrNull(
          label: 'Variation',
          initialValue: 'Dip (Garlic Mayo, BBQ Sauce)',
        );
        final showBadge = context.knobs.boolean(
          label: 'Badge',
          initialValue: true,
        );
        final showPrice = context.knobs.boolean(
          label: 'Price',
          initialValue: true,
        );
        final editable = context.knobs.boolean(
          label: 'Editable (waiter)',
          initialValue: true,
        );
        final removable = context.knobs.boolean(
          label: 'Removable',
          initialValue: true,
        );
        final showDivider = context.knobs.boolean(
          label: 'Divider',
          initialValue: false,
        );
        final itemNote = context.knobs.stringOrNull(
          label: 'Note (item)',
          initialValue: 'Sin cebolla',
        );
        final editableNote = context.knobs.boolean(
          label: 'Editable note',
          initialValue: false,
        );

        return _TicketItemDemo(
          title: title.isEmpty ? 'Ítem' : title,
          variation: variation?.isEmpty ?? true ? null : variation,
          showBadge: showBadge,
          showPrice: showPrice,
          editable: editable,
          removable: removable,
          showDivider: showDivider,
          note: itemNote?.isEmpty ?? true ? null : itemNote,
          editableNote: editableNote,
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Perforated Divider',
      builder: (context) {
        final dashWidth = context.knobs.double.slider(
          label: 'Dash Width',
          initialValue: 6,
          min: 2,
          max: 16,
        );
        final dashGap = context.knobs.double.slider(
          label: 'Dash Gap',
          initialValue: 4,
          min: 2,
          max: 16,
        );
        final thickness = context.knobs.double.slider(
          label: 'Thickness',
          initialValue: 1,
          min: 1,
          max: 4,
        );

        return _Preview(
          child: TmPerforatedDivider(
            dashWidth: dashWidth,
            dashGap: dashGap,
            thickness: thickness,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Accordion',
      builder: (context) {
        final allowMultiple = context.knobs.boolean(
          label: 'Allow Multiple',
          initialValue: false,
        );
        final initiallyExpanded = context.knobs.boolean(
          label: 'Initially Expanded',
          initialValue: true,
        );

        return _Preview(
          child: TmAccordion(
            allowMultiple: allowMultiple,
            initiallyExpanded: initiallyExpanded ? const {0} : const {},
            items: const [
              TmAccordionItem(
                title: 'Detalles del producto',
                content: Text(
                  'Descripción, materiales y especificaciones del producto.',
                ),
              ),
              TmAccordionItem(
                title: 'Envío y devoluciones',
                content: Text(
                  'Envío gratis en compras superiores a \$100.000.',
                ),
              ),
              TmAccordionItem(
                title: 'Deshabilitado',
                content: Text('No se puede expandir.'),
                enabled: false,
              ),
            ],
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Carousel',
      builder: (context) {
        final autoPlay = context.knobs.boolean(
          label: 'Auto Play',
          initialValue: false,
        );
        final showIndicators = context.knobs.boolean(
          label: 'Indicators',
          initialValue: true,
        );
        final viewportFraction = context.knobs.double.slider(
          label: 'Viewport Fraction',
          initialValue: 1,
          min: 0.6,
          max: 1,
        );

        return _Preview(
          child: TmCarousel(
            height: 200,
            autoPlay: autoPlay,
            showIndicators: showIndicators,
            viewportFraction: viewportFraction,
            children: const [
              _CarouselSlide(index: 1),
              _CarouselSlide(index: 2),
              _CarouselSlide(index: 3),
            ],
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Note',
      builder: (context) {
        final variant = context.knobs.object.dropdown(
          label: 'Variant',
          options: TmNoteVariant.values,
          initialOption: TmNoteVariant.warning,
          labelBuilder: _noteVariantLabel,
        );
        final style = context.knobs.object.dropdown(
          label: 'Style',
          options: TmNoteStyle.values,
          initialOption: TmNoteStyle.boxed,
          labelBuilder: (value) =>
              value == TmNoteStyle.boxed ? 'Boxed' : 'Inline',
        );
        final showLabel = context.knobs.boolean(
          label: 'Label',
          initialValue: true,
        );

        return _Preview(
          child: TmNote(
            label: showLabel ? 'Chef Note / Special Instructions' : null,
            message:
                'Extra spicy on wings. Serve lime beverage well iced before meals.',
            variant: variant,
            style: style,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Order Ticket (cart)',
      builder: (context) {
        final showPrices = context.knobs.boolean(
          label: 'Prices',
          initialValue: true,
        );
        final showNote = context.knobs.boolean(
          label: 'Note',
          initialValue: true,
        );
        final notePosition = context.knobs.object.dropdown(
          label: 'Note position',
          options: TmOrderTicketNotePosition.values,
          initialOption: TmOrderTicketNotePosition.fixedBottom,
          labelBuilder: (value) => switch (value) {
            TmOrderTicketNotePosition.fixedBottom => 'Fixed bottom',
            TmOrderTicketNotePosition.fixedTop => 'Fixed top',
            TmOrderTicketNotePosition.scroll => 'Scroll',
          },
        );

        return _Preview(
          child: _OrderTicketCartDemo(
            showPrices: showPrices,
            showNote: showNote,
            notePosition: notePosition,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Order Ticket (kds)',
      builder: (context) {
        final showNote = context.knobs.boolean(
          label: 'Note',
          initialValue: true,
        );

        return _Preview(child: _OrderTicketKdsDemo(showNote: showNote));
      },
    ),
    WidgetbookUseCase(
      name: 'Order Ticket (empty)',
      builder: (context) {
        return _Preview(
          child: TmOrderTicket(
            title: 'Order# 100084',
            subtitle: 'En sitio • Mesa 04',
            height: 360,
            actions: [
              TmButton(
                label: 'Vaciar',
                variant: TmButtonVariant.outlined,
                onPressed: () {},
              ),
            ],
          ),
        );
      },
    ),
  ],
);

class _OrderTicketCartDemo extends StatefulWidget {
  const _OrderTicketCartDemo({
    required this.showPrices,
    required this.showNote,
    required this.notePosition,
  });

  final bool showPrices;
  final bool showNote;
  final TmOrderTicketNotePosition notePosition;

  @override
  State<_OrderTicketCartDemo> createState() => _OrderTicketCartDemoState();
}

class _OrderTicketCartDemoState extends State<_OrderTicketCartDemo> {
  num _tenders = 2;
  num _lime = 1;
  num _burger = 1;

  @override
  Widget build(BuildContext context) {
    return TmOrderTicket.cart(
      title: 'Order# 100084',
      subtitle: 'En sitio • Mesa 04 | 3 personas',
      badge: const TmBadge(label: 'Mesa #04'),
      onEdit: () {},
      height: 560,
      items: [
        TmTicketItem(
          title: 'Crispy Chicken Tenders',
          badge: const TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error),
          variation: 'Dip (Garlic Mayo, BBQ Sauce)',
          note: 'Sin cebolla',
          quantity: _tenders,
          price: widget.showPrices ? '\$16.00' : null,
          onQuantityChanged: (value) => setState(() => _tenders = value),
          onRemove: () {},
          showDivider: true,
        ),
        TmTicketItem(
          title: 'Fresh Lime Soda',
          badge: const TmBadge(label: 'Veg', variant: TmBadgeVariant.success),
          variation: 'Cold Drink Type (Extra Juice, Iced)',
          quantity: _lime,
          price: widget.showPrices ? '\$4.50' : null,
          onQuantityChanged: (value) => setState(() => _lime = value),
          onRemove: () {},
          showDivider: true,
        ),
        TmTicketItem(
          title: 'Beef Burger Deluxe',
          quantity: _burger,
          price: widget.showPrices ? '\$11.00' : null,
          onQuantityChanged: (value) => setState(() => _burger = value),
          onRemove: () {},
        ),
      ],
      note: widget.showNote
          ? const TmNote(
              label: 'Chef Note / Special Instructions',
              message:
                  '"Extra spicy on wings. Serve lime beverage well iced before meals."',
            )
          : null,
      notePosition: widget.notePosition,
      summary: widget.showPrices
          ? const [
              TmTicketSummaryRow(label: 'Subtotal', value: '\$31.50'),
              TmTicketSummaryRow(
                label: 'Promo (10%)',
                value: '-\$3.15',
                variant: TmTicketSummaryRowVariant.discount,
              ),
              TmTicketSummaryRow(label: 'IVA (19%)', value: '\$1.54'),
            ]
          : const [],
      totalValue: widget.showPrices ? '\$32.39' : null,
      totalCaption: 'Impuestos incluidos',
      actions: [
        TmButton(
          label: 'Vaciar',
          variant: TmButtonVariant.outlined,
          onPressed: () {},
        ),
        TmButton(label: 'Enviar a cocina', onPressed: () {}),
      ],
    );
  }
}

class _OrderTicketKdsDemo extends StatelessWidget {
  const _OrderTicketKdsDemo({required this.showNote});

  final bool showNote;

  @override
  Widget build(BuildContext context) {
    return TmOrderTicket.kds(
      title: 'Order# 100084',
      subtitle: 'Mesa 03 | 4 personas • En sitio',
      badge: const TmBadge(
        label: 'Nuevo',
        variant: TmBadgeVariant.primary,
        style: TmBadgeStyle.soft,
      ),
      height: 520,
      items: const [
        TmTicketItem(
          title: 'Fresh Lime',
          badge: TmBadge(label: 'Veg', variant: TmBadgeVariant.success),
          variation: 'Cold Drink Type (Extra Juice, Iced)',
          quantity: 1,
          showDivider: true,
        ),
        TmTicketItem(
          title: 'Crispy Chicken Tenders',
          badge: TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error),
          variation: 'Dip (Garlic Mayo, BBQ Sauce)',
          note: 'Sin cebolla',
          quantity: 2,
          showDivider: true,
        ),
        TmTicketItem(
          title: 'Beef Burger Deluxe',
          note: 'Término medio',
          quantity: 1,
        ),
      ],
      note: showNote
          ? const TmNote(
              label: 'Chef Note',
              message: 'Servir la bebida bien fría antes del plato.',
            )
          : null,
      action: TmButton(
        label: 'Start Cooking',
        suffixIcon: const Icon(Icons.double_arrow),
        onPressed: () {},
      ),
    );
  }
}

class _TicketItemDemo extends StatefulWidget {
  const _TicketItemDemo({
    required this.title,
    required this.variation,
    required this.showBadge,
    required this.showPrice,
    required this.editable,
    required this.removable,
    required this.showDivider,
    required this.note,
    required this.editableNote,
  });

  final String title;
  final String? variation;
  final bool showBadge;
  final bool showPrice;
  final bool editable;
  final bool removable;
  final bool showDivider;
  final String? note;
  final bool editableNote;

  @override
  State<_TicketItemDemo> createState() => _TicketItemDemoState();
}

class _TicketItemDemoState extends State<_TicketItemDemo> {
  num _quantity = 2;
  final _noteController = TextEditingController(text: 'Sin cebolla');

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final noteWidget = widget.editableNote
        ? TmNote(
            style: TmNoteStyle.inline,
            content: TmInput(
              controller: _noteController,
              hintText: 'Nota para cocina...',
              onChanged: (_) => setState(() {}),
            ),
          )
        : null;

    return _Preview(
      child: TmTicketItem(
        title: widget.title,
        badge: widget.showBadge
            ? const TmBadge(label: 'Non-Veg', variant: TmBadgeVariant.error)
            : null,
        variation: widget.variation,
        note: widget.editableNote ? null : widget.note,
        noteWidget: noteWidget,
        quantity: _quantity,
        price: widget.showPrice ? '\$16.00' : null,
        onQuantityChanged: widget.editable
            ? (value) => setState(() => _quantity = value)
            : null,
        onRemove: widget.removable ? () {} : null,
        showDivider: widget.showDivider,
      ),
    );
  }
}

class _CarouselSlide extends StatelessWidget {
  const _CarouselSlide({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: tm.colors.primarySubtle,
        borderRadius: BorderRadius.circular(TmRadius.md),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.image_outlined, size: 48, color: tm.colors.primary),
          const SizedBox(height: 8),
          Text(
            'Slide $index',
            style: tm.textTheme.bodySMMedium.copyWith(
              color: tm.colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          child: child,
        ),
      ),
    );
  }
}

class _DemoContent extends StatelessWidget {
  const _DemoContent();

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Título de la tarjeta',
          style: tm.textTheme.subheadingSM.copyWith(
            color: tm.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Contenido de ejemplo dentro de la tarjeta.',
          style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
        ),
      ],
    );
  }
}

String _badgeVariantLabel(TmBadgeVariant variant) {
  return switch (variant) {
    TmBadgeVariant.neutral => 'Neutral',
    TmBadgeVariant.primary => 'Primary',
    TmBadgeVariant.secondary => 'Secondary',
    TmBadgeVariant.success => 'Success',
    TmBadgeVariant.warning => 'Warning',
    TmBadgeVariant.error => 'Error',
  };
}

String _avatarSizeLabel(TmAvatarSize size) {
  return switch (size) {
    TmAvatarSize.small => 'Small',
    TmAvatarSize.medium => 'Medium',
    TmAvatarSize.large => 'Large',
  };
}

String _statusVariantLabel(TmStatusVariant variant) {
  return switch (variant) {
    TmStatusVariant.neutral => 'Neutral',
    TmStatusVariant.info => 'Info',
    TmStatusVariant.success => 'Success',
    TmStatusVariant.warning => 'Warning',
    TmStatusVariant.error => 'Error',
  };
}

String _noteVariantLabel(TmNoteVariant variant) {
  return switch (variant) {
    TmNoteVariant.neutral => 'Neutral',
    TmNoteVariant.info => 'Info',
    TmNoteVariant.success => 'Success',
    TmNoteVariant.warning => 'Warning',
    TmNoteVariant.error => 'Error',
  };
}
