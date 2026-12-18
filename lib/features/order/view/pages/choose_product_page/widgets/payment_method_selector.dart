import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/image.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order/model/order_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/order/model/payment_methods_model.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/payment_method_option.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class PaymentMethodSelector extends ConsumerStatefulWidget {
  const PaymentMethodSelector({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PaymentMethodSelectorState();
}

class _PaymentMethodSelectorState extends ConsumerState<PaymentMethodSelector> {
  PaymentMethodModel? activePaymentMethod;

  @override
  void initState() {
    super.initState();
    final paymentMethod =
        ref.read(orderViewmodelProvider.select((v) => v.order.paymentMethod));
    setState(() => activePaymentMethod = paymentMethod);
  }

  void _setActivePaymentMethod(PaymentMethodModel paymentMethod) {
    setState(() => activePaymentMethod = paymentMethod);
  }

  void _selectPaymentMethod() {
    if (activePaymentMethod == null) return;

    ref.read(orderViewmodelProvider.notifier)
      ..setPaymentMethod(activePaymentMethod!)
      ..setUi(OrderViewmodelStateModelUi.form);
  }

  @override
  Widget build(BuildContext context) {
    final provider = getPaymentMethodsProvider;

    return Column(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Metode pembayaran',
          style: TextStyle(
            color: MyColors.mineSharft,
            fontSize: 24.h,
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: AsyncValueWidget(
            value: ref.watch(provider),
            refreshAction: () => ref.invalidate(provider),
            skipLoadingOnRefresh: true,
            data: (data) => Column(
              spacing: 15.h,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (data.offline != null)
                  ExpandablePaymentMethods(
                    title: 'Tunai di kasir',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: [data.offline!],
                    onPressed: _setActivePaymentMethod,
                  ),
                if ((data.qris ?? []).isNotEmpty)
                  ExpandablePaymentMethods(
                    title: 'QRIS',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: data.qris,
                    onPressed: _setActivePaymentMethod,
                  ),
                if ((data.bankTransfer ?? []).isNotEmpty)
                  ExpandablePaymentMethods(
                    title: 'Transfer bank',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: data.bankTransfer,
                    onPressed: _setActivePaymentMethod,
                  ),
                if ((data.directDebit ?? []).isNotEmpty)
                  ExpandablePaymentMethods(
                    title: 'Debit langsung',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: data.directDebit,
                    onPressed: _setActivePaymentMethod,
                  ),
                if ((data.ewallet ?? []).isNotEmpty)
                  ExpandablePaymentMethods(
                    title: 'E-Wallet',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: data.ewallet,
                    onPressed: _setActivePaymentMethod,
                  ),
                if ((data.creditCard ?? []).isNotEmpty)
                  ExpandablePaymentMethods(
                    title: 'Kartu kredit',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: data.creditCard,
                    onPressed: _setActivePaymentMethod,
                  ),
                if ((data.paylater ?? []).isNotEmpty)
                  ExpandablePaymentMethods(
                    title: 'Paylater',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: data.paylater,
                    onPressed: _setActivePaymentMethod,
                  ),
                if ((data.retailOutlet ?? []).isNotEmpty)
                  ExpandablePaymentMethods(
                    title: 'Gerai retail',
                    activePaymentMethod: activePaymentMethod,
                    paymentMethods: data.retailOutlet,
                    onPressed: _setActivePaymentMethod,
                  ),
              ],
            ),
          ),
        ),
        Column(
          spacing: 15.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ThemedButton.primary(
              onPressed: activePaymentMethod == null
                  ? null
                  : () => _selectPaymentMethod(),
              title: 'Pilih',
            ),
            ThemedButton.secondary(
              onPressed: () => ref
                  .read(orderViewmodelProvider.notifier)
                  .setUi(OrderViewmodelStateModelUi.form),
              title: 'Batal',
            ),
          ],
        )
      ],
    );
  }
}

class ExpandablePaymentMethods extends ConsumerStatefulWidget {
  const ExpandablePaymentMethods({
    super.key,
    required this.title,
    this.activePaymentMethod,
    this.paymentMethods,
    this.onPressed,
  });

  final String title;
  final PaymentMethodModel? activePaymentMethod;
  final List<PaymentMethodModel>? paymentMethods;
  final void Function(PaymentMethodModel paymentMethod)? onPressed;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ExpandablePaymentMethodsState();
}

class _ExpandablePaymentMethodsState
    extends ConsumerState<ExpandablePaymentMethods> {
  bool expanded = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 15.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Pressable(
          onTap: () => setState(() => expanded = !expanded),
          child: Row(
            spacing: 15.h,
            children: [
              Expanded(
                child: Text(
                  widget.title,
                  style: TextStyle(
                    color: MyColors.mineSharft,
                    fontSize: 24.h,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Icon(
                expanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                size: 24.h,
                color: MyColors.jumbo,
              ),
            ],
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: !expanded
              ? const SizedBox.shrink()
              : SizedBox(
                  height: expanded ? null : 0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: (widget.paymentMethods ?? [])
                        .map(
                          (e) => Pressable(
                            onTap: () => widget.onPressed?.call(e),
                            child: PaymentMethodOption(
                              image: convertBase64ImageToBytes(e.image),
                              name: e.channelCode,
                              isSelected: e.paymentMethodId ==
                                  widget.activePaymentMethod?.paymentMethodId,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
        ),
      ],
    );
  }
}
