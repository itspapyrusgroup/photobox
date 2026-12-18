import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/order_payment_invoice_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/repositories/order_print_addons_repository.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/customer_info.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/order_summary.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/payment_success.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/qris_for_payment.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

enum _ActiveSection {
  form,
  submittingOrder,
  submissionFailed,
  qrisPaymentPending,
  qrisPaymentSuccess,
}

class OrderForm extends ConsumerStatefulWidget {
  const OrderForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OrderFormState();
}

class _OrderFormState extends ConsumerState<OrderForm> {
  bool _isOrderSubmitted = false;
  OrderPaymentInvoiceModel? _orderSubmissionResult;
  bool _hasPayed = false;

  Future<void> _submitOrder() async {
    setState(() {
      _isOrderSubmitted = false;
      _orderSubmissionResult = null;
      _hasPayed = false;
    });

    final res = await ref
        .read(orderPrintAddonsSubmissionProvider.notifier)
        .submitOrder();
    if (!ref.context.mounted) return;

    setState(() => _isOrderSubmitted = true);

    res.fold(
      (l) => debugPrint('[_submitOrder()] Failed submit order: $l'),
      (invoice) {
        ref
            .read(orderPrintAddonsViewmodelProvider.notifier)
            .setSubmitOrderResponse(invoice);
        setState(() => _orderSubmissionResult = invoice);
      },
    );
  }

  Future<void> _onPaymentSuccess() async {
    setState(() => _hasPayed = true);
  }

  void _cancel() {
    // ref.read(orderPrintAddonsViewmodelProvider.notifier).reset();
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final total = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.order.total));
    final isItemsValid = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.order.addOns.isNotEmpty));
    final (isLoading, error) = ref.watch(orderPrintAddonsSubmissionProvider
        .select((v) => (v.isLoading, v.error)));
    final canSubmitOrder = isItemsValid && !isLoading;

    final shownUi = isLoading
        ? _ActiveSection.submittingOrder
        : error != null
            ? _ActiveSection.submissionFailed
            : _hasPayed
                ? _ActiveSection.qrisPaymentSuccess
                : _isOrderSubmitted
                    ? _ActiveSection.qrisPaymentPending
                    : _ActiveSection.form;

    return MyCard(
      padding: const EdgeInsets.all(50).h,
      child: switch (shownUi) {
        _ActiveSection.form => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(right: 25).h,
                        child: const CustomerInfo(),
                      ),
                    ),
                    VerticalDivider(
                      thickness: 1.h,
                      width: 1.h,
                      color: const Color(0xFF303030).withValues(alpha: .3),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(left: 25).h,
                        child: const OrderSummary(),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              ThemedButton.primary(
                onPressed: canSubmitOrder ? _submitOrder : null,
                title: 'Lanjut bayar',
              ),
              SizedBox(height: 15.h),
              ThemedButton.secondary(
                onPressed: _cancel,
                title: 'Batal',
              ),
            ],
          ),
        _ActiveSection.submittingOrder => const FullscreenProgressIndicator(
            text: 'Membuat kode QR...',
          ),
        _ActiveSection.submissionFailed => Column(
            spacing: 30.h,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TODO: Finish this UI
              const ErrorMessage(
                message: 'Pesanan gagal dikirim. Coba lagi ya.',
              ),
              ThemedButton.primary(
                onPressed: _submitOrder,
                title: 'Coba lagi',
              ),
              ThemedButton.secondary(
                onPressed: _cancel,
                title: 'Batalkan pesanan',
              ),
            ],
          ),
        _ActiveSection.qrisPaymentPending => QrisForPayment(
            referenceId: _orderSubmissionResult!.referenceId,
            qrString: _orderSubmissionResult!.qrString!,
            total: total,
            onPaymentStatusUpdated: (status) {
              if (status == PaymentStatus.PAID) {
                _onPaymentSuccess();
              }
            },
            onRetryPressed: _submitOrder,
            onCancelPressed: _cancel,
          ),
        _ActiveSection.qrisPaymentSuccess => const PaymentSuccess(),
      },
    );
  }
}
