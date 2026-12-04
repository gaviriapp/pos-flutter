import 'package:flutter/material.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_checkout_order_summary.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_document_type.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_invoice_data.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_payment_details.dart';
import 'package:temgic_pos/shared/widgets/payment/models/pos_payment_method.dart';
import 'package:temgic_pos/shared/widgets/payment/pos_checkout_billing_section.dart';
import 'package:temgic_pos/shared/widgets/payment/pos_checkout_cash_section.dart';
import 'package:temgic_pos/shared/widgets/payment/pos_checkout_order_summary_section.dart';
import 'package:temgic_pos/shared/widgets/payment/pos_checkout_payment_method_section.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pantalla de cobro que ocupa el panel lateral de ventas.
///
/// Captura el método de pago, el efectivo recibido y los datos de facturación
/// opcionales. No procesa el pago: notifica los datos con [onConfirmPayment].
class PosCheckoutPaymentView extends StatefulWidget {
  /// Crea el [PosCheckoutPaymentView].
  const new({
    required this.orderSummary,
    required this.paymentMethods,
    required this.onBack,
    required this.onConfirmPayment,
    super.key,
  });

  /// Resumen de la orden a cobrar.
  final PosCheckoutOrderSummary orderSummary;

  /// Métodos de pago disponibles.
  final List<PosPaymentMethod> paymentMethods;

  /// Callback para volver a la cuenta.
  final VoidCallback onBack;

  /// Callback al confirmar el cobro.
  final ValueChanged<PosPaymentDetails> onConfirmPayment;

  @override
  State<PosCheckoutPaymentView> createState() => _PosCheckoutPaymentViewState();
}

class _PosCheckoutPaymentViewState extends State<PosCheckoutPaymentView> {
  late PosPaymentMethod _selectedMethod;
  final TextEditingController _cashReceivedController = TextEditingController();
  final TextEditingController _documentNumberController = TextEditingController();
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _customerEmailController = TextEditingController();
  PosDocumentType _documentType = PosDocumentType.cc;
  int? _cashReceived;
  bool _invoiceEnabled = true;

  bool get _isCash => _selectedMethod == PosPaymentMethod.cash;

  int? get _change {
    final received = _cashReceived;
    if (!_isCash || received == null) {
      return null;
    }
    return received - widget.orderSummary.total;
  }

  bool get _canConfirm {
    if (!_isCash) {
      return true;
    }
    final received = _cashReceived;
    return received != null && received >= widget.orderSummary.total;
  }

  @override
  void initState() {
    super.initState();
    assert(widget.paymentMethods.isNotEmpty, 'Debe haber al menos un método de pago.');
    _selectedMethod = widget.paymentMethods.first;
  }

  @override
  void dispose() {
    _cashReceivedController.dispose();
    _documentNumberController.dispose();
    _customerNameController.dispose();
    _customerEmailController.dispose();
    super.dispose();
  }

  void _onMethodChanged(int? id) {
    final method = PosPaymentMethod.fromId(id);
    if (method != null) {
      setState(() => _selectedMethod = method);
    }
  }

  void _onCashReceivedChanged(String value) {
    setState(() {
      _cashReceived = int.tryParse(value);
    });
  }

  void _onInvoiceChanged(bool? value) {
    setState(() {
      _invoiceEnabled = value ?? false;
    });
  }

  void _onDocumentTypeChanged(int? id) {
    final type = PosDocumentType.fromId(id);
    if (type != null) {
      setState(() => _documentType = type);
    }
  }

  void _confirm() {
    if (!_canConfirm) {
      return;
    }

    final isCash = _isCash;
    final received = isCash ? (_cashReceived ?? 0) : 0;
    final change = isCash ? received - widget.orderSummary.total : 0;
    final invoice = _invoiceEnabled
        ? PosInvoiceData(
            documentType: _documentType.label,
            documentNumber: _documentNumberController.text.trim(),
            customerName: _customerNameController.text.trim(),
            customerEmail: _customerEmailController.text.trim(),
          )
        : null;

    widget.onConfirmPayment(
      PosPaymentDetails(
        method: _selectedMethod,
        total: widget.orderSummary.total,
        cashReceived: received,
        change: change,
        invoice: invoice,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: colors.background, borderRadius: BorderRadius.circular(TmRadius.xl)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CheckoutHeader(onBack: widget.onBack),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(TmSpacing.lg, 0, TmSpacing.lg, TmSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PosCheckoutPaymentMethodSection(
                    paymentMethods: widget.paymentMethods,
                    selectedMethod: _selectedMethod,
                    onChanged: _onMethodChanged,
                  ),
                  const SizedBox(height: TmSpacing.xl),
                  if (_isCash) ...[
                    PosCheckoutCashSection(
                      controller: _cashReceivedController,
                      change: _change,
                      onChanged: _onCashReceivedChanged,
                    ),
                    const SizedBox(height: TmSpacing.xl),
                  ] else ...[
                    const TmBanner(message: 'El cobro se registrará como transferencia.'),
                    const SizedBox(height: TmSpacing.xl),
                  ],
                  PosCheckoutBillingSection(
                    invoiceEnabled: _invoiceEnabled,
                    onInvoiceChanged: _onInvoiceChanged,
                    documentType: _documentType,
                    onDocumentTypeChanged: _onDocumentTypeChanged,
                    documentNumberController: _documentNumberController,
                    customerNameController: _customerNameController,
                    customerEmailController: _customerEmailController,
                  ),
                  const SizedBox(height: TmSpacing.xl),
                  PosCheckoutOrderSummarySection(summary: widget.orderSummary),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.lg),
            child: TmButton(
              label: 'Confirmar cobro',
              size: TmButtonSize.large,
              width: double.infinity,
              onPressed: _canConfirm ? _confirm : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// Cabecera del checkout con retorno y título centrado.
class _CheckoutHeader extends StatelessWidget {
  const new({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.all(TmSpacing.lg),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onBack,
              style: TextButton.styleFrom(
                foregroundColor: colors.error,
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 36),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: const Icon(Icons.arrow_back, size: TmSizes.iconMd),
              label: Text('Volver a la cuenta', style: tm.textTheme.bodySMMedium),
            ),
          ),
          Text(
            'Cobrar',
            style: tm.textTheme.headingXL.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
        ],
      ),
    );
  }
}
