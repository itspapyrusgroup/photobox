import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/my_divider.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/order_item_data.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/payment_method_option.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/section_header.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class OrderSummary extends ConsumerWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedAddons = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.order.addOns));

    final subtotal = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.order.subtotal));
    final taxRate = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.order.taxRate));
    final tax =
        ref.watch(orderPrintAddonsViewmodelProvider.select((v) => v.order.tax));
    final total = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.order.total));

    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'Ringkasan'),
        Column(
          spacing: 15.h,
          mainAxisSize: MainAxisSize.min,
          children: [
            ...selectedAddons.map(
              (e) {
                final orderItem = ref.read(
                    orderPrintAddonsViewmodelProvider.select(
                        (v) => v.order.getOrderItem(e.addon.addons.data.id)));
                return OrderItemData(
                  title: e.addon.addons.data.name,
                  nominal: e.addon.addons.data.price,
                  checked: (orderItem?.quantity ?? 0) > 0,
                  qty: (orderItem?.quantity ?? 0),
                  onQtyChange: (qty) {
                    if (qty < 1) return;
                    ref
                        .read(orderPrintAddonsViewmodelProvider.notifier)
                        .setAddonQty(addon: e.addon, qty: qty);
                  },
                );
              },
            ),
            const MyDivider(),
            OrderItemData(
              title: 'Subtotal',
              nominal: subtotal,
            ),
            if (taxRate != 0)
              OrderItemData(
                title: 'Pajak ${(taxRate * 100).round()}%',
                nominal: tax,
              ),
            const MyDivider(),
            OrderItemData(
              title: 'Total',
              nominal: total,
            ),
          ],
        ),
        const SectionHeader(title: 'Pembayaran'),
        const PaymentMethodOption(
          name: 'QRIS',
          isSelected: true,
        ),
      ],
    );
  }
}
