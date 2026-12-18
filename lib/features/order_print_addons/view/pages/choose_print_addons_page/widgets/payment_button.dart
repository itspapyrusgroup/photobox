import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/order_print_addons_dialog.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class PaymentButton extends ConsumerWidget {
  const PaymentButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasAddonsSelected = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.order.addOns.isNotEmpty));

    return ThemedButton.primary(
      onPressed:
          hasAddonsSelected ? () => showOrderPrintAddonsDialog(context) : null,
      title: 'Bayar',
    );
  }
}
