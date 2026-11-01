import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/utils/image.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/order/model/payment_methods_model.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/payment_method_option.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class PaymentMethodSelectorLite extends ConsumerWidget {
  const PaymentMethodSelectorLite({super.key});

  void _onPaymentMethodSelected(
    WidgetRef ref,
    PaymentMethodModel paymentMethod,
  ) {
    ref.read(orderViewmodelProvider.notifier).setPaymentMethod(paymentMethod);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPaymentMethod = ref.watch(
      orderViewmodelProvider.select((v) => v.order.paymentMethod),
    );

    final provider = getPaymentMethodsProvider;

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      data: (data) {
        final offline = data.offline;
        final qris = data.qris?.firstOrNull;
        final bankTransfer = data.bankTransfer?.firstOrNull;

        // Shows QRIS and bank transfer or any selected payment method and limit to 2 items
        final paymentMethods = [
          offline,
          qris,
          selectedPaymentMethod,
          bankTransfer,
        ].whereType<PaymentMethodModel>().toSet().take(2);

        return RefreshIndicator(
          onRefresh: () => ref.refresh(provider.future),
          child: Column(
            spacing: 15.h,
            mainAxisSize: MainAxisSize.min,
            children: paymentMethods
                .map(
                  (paymentMethod) => Pressable(
                    onTap: () => _onPaymentMethodSelected(ref, paymentMethod),
                    child: PaymentMethodOption(
                      image: convertBase64ImageToBytes(paymentMethod.image),
                      name: paymentMethod.channelCode,
                      isSelected: paymentMethod.paymentMethodId ==
                          selectedPaymentMethod?.paymentMethodId,
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
