import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/model/payment_status_model.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/validators.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order/model/order_payment_invoice_model.dart';
import 'package:papyrusphotobox/features/order/model/order_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/customer_info_form.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/order_summary.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/payment_method_selector.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/voucher_selector.dart';
import 'package:papyrusphotobox/features/order/view/pages/order_package_status_page/order_package_status_page.dart';
import 'package:papyrusphotobox/features/order/view/widgets/qris_for_payment.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

enum _OrderState {
  form,
  paymentMethods,
  vouchers,
  submittingOrder,
  submissionFailed,
  qrisPaymentPending,
}

class OrderForm extends ConsumerStatefulWidget {
  const OrderForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _OrderFormState();
}

class _OrderFormState extends ConsumerState<OrderForm> {
  bool? _isQrisSelected;
  OrderPaymentInvoiceModel? _orderSubmissionResult;

  Future<void> _prepareOrderSubmission() async {
    final res = await ref
        .read(offlinePaymentMethodCheckingViewmodelProvider.notifier)
        .hasOfflinePaymentMethod();
    res.fold(
      (l) => debugPrint(
        '[_prepareOrderSubmission()] Failed preparing order submission: $l',
      ),
      (offlinePaymentMethod) {
        if (offlinePaymentMethod != null) {
          debugPrint(
              '[_prepareOrderSubmission()] Changing payment method to offline');
          ref
              .read(orderViewmodelProvider.notifier)
              .setPaymentMethod(offlinePaymentMethod);
        }
        _submitOrder();
      },
    );
  }

  Future<void> _submitOrder() async {
    final res = await ref.read(orderSubmissionProvider.notifier).submitOrder();
    if (!ref.context.mounted) return;

    setState(() {
      _isQrisSelected =
          ref.read(orderViewmodelProvider.select((v) => v.order.isQrisPayment));
    });

    res.fold(
      (l) => debugPrint('[_submitOrder()] Failed submit order: $l'),
      (invoice) {
        ref
            .read(orderViewmodelProvider.notifier)
            .setSubmitOrderResponse(invoice);
        setState(() => _orderSubmissionResult = invoice);

        // Prevent page redirection for QRIS payment because it is handled in QrisForPayment widget.
        final isQr = ref
            .read(orderViewmodelProvider.select((v) => v.order.isQrisPayment));
        if (isQr) return;

        final isOffline = ref.read(
            orderViewmodelProvider.select((v) => v.order.isOfflinePayment));
        if (isOffline) {
          ref.context.goNamed(
            AppPaths.orderPackageStatus.path,
            queryParameters: {'status': 'pending', 'isOffline': 'true'},
          );
          return;
        }

        ref.context.goNamed(
          AppPaths.orderPackageStatus.path,
          queryParameters: {
            'status': OrderPackageStatusPageStatus.pending.name
          },
        );
      },
    );
  }

  void _onPaymentStatusUpdated(PaymentStatusModel paymentStatus) {
    if (paymentStatus.paymentStatus != PaymentStatus.paid) return;

    final directOrder = ref
            .read(deviceConfigurationsNotifierProvider)
            .serviceType
            ?.directOrder ==
        true;
    if (directOrder) {
      context.goNamed(
        AppPaths.prePhotosCaptureQrCodeScan.path,
        queryParameters: {'transactionCode': paymentStatus.transactionCode},
      );
      return;
    }

    context.goNamed(
      AppPaths.orderPackageStatus.path,
      queryParameters: {
        'status': 'paid',
        'transactionCode': paymentStatus.transactionCode,
      },
    );
  }

  void _cancel() {
    ref.read(orderViewmodelProvider.notifier)
      ..unsetPackage()
      ..unsetVoucher();
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final (
      isOfflinePaymentMethodCheckingLoading,
      offlinePaymentMethodCheckingError
    ) = ref.watch(offlinePaymentMethodCheckingViewmodelProvider
        .select((v) => (v.isLoading, v.error)));
    final (isSubmissionLoading, submissionError) = ref
        .watch(orderSubmissionProvider.select((v) => (v.isLoading, v.error)));

    final isLoading =
        isOfflinePaymentMethodCheckingLoading || isSubmissionLoading;
    final error = submissionError ?? offlinePaymentMethodCheckingError;

    final activeUi = ref.watch(orderViewmodelProvider.select((v) => v.ui));
    final shownUi = isLoading
        ? _OrderState.submittingOrder
        : error != null
            ? _OrderState.submissionFailed
            : _isQrisSelected == true
                ? _OrderState.qrisPaymentPending
                : activeUi == OrderViewmodelStateModelUi.form
                    ? _OrderState.form
                    : activeUi == OrderViewmodelStateModelUi.paymentMethods
                        ? _OrderState.paymentMethods
                        : _OrderState.vouchers;

    final (total, customerEmail) = ref.watch(orderViewmodelProvider
        .select((v) => (v.order.total, v.order.customer.email)));
    final isCustomerValid = validateEmail(customerEmail) == null;
    final isPaymentMethodValid = ref.watch(
        orderViewmodelProvider.select((v) => v.order.paymentMethod != null));
    final canSubmitOrder = isCustomerValid && isPaymentMethodValid;

    return MyCard(
      padding: const EdgeInsets.all(50).h,
      child: switch (shownUi) {
        _OrderState.form => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(right: 25).h,
                        child: const CustomerInfoForm(),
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
                onPressed: canSubmitOrder ? _prepareOrderSubmission : null,
                title: 'Lanjut bayar',
              ),
              SizedBox(height: 15.h),
              ThemedButton.secondary(
                onPressed: _cancel,
                title: 'Batal',
              ),
            ],
          ),
        _OrderState.paymentMethods => const PaymentMethodSelector(),
        _OrderState.vouchers => const VoucherSelector(),
        _OrderState.submittingOrder => const FullscreenProgressIndicator(),
        _OrderState.submissionFailed => Column(
            spacing: 30.h,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TODO: Finish this UI
              const ErrorMessage(
                message: 'Pesanan gagal dikirim. Coba lagi ya.',
              ),
              ThemedButton.primary(
                onPressed: _prepareOrderSubmission,
                title: 'Coba lagi',
              ),
              ThemedButton.secondary(
                onPressed: _cancel,
                title: 'Batalkan pesanan',
              ),
            ],
          ),
        _OrderState.qrisPaymentPending => QrisForPayment(
            referenceId: _orderSubmissionResult!.referenceId,
            qrString: _orderSubmissionResult!.qrString!,
            total: total,
            onPaymentStatusUpdated: _onPaymentStatusUpdated,
            onRetryPressed: _prepareOrderSubmission,
            onCancelPressed: _cancel,
          ),
      },
    );
  }
}
