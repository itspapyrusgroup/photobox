import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/features/order_editing_addons/view/widgets/my_divider.dart';
import 'package:papyrusphotobox/features/order_editing_addons/view/widgets/order_item_data.dart';
import 'package:papyrusphotobox/features/order_editing_addons/view/widgets/payment_method_option.dart';
import 'package:papyrusphotobox/features/order_editing_addons/view/widgets/section_header.dart';
import 'package:papyrusphotobox/features/order_editing_addons/viewmodel/order_editing_addons_viewmodel.dart';

class OrderSummary extends ConsumerWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getEditingTimerAddonsProvider;

    final subtotal = ref.watch(
        orderEditingAddonsViewmodelProvider.select((v) => v.order.subtotal));
    final taxRate = ref.watch(
        orderEditingAddonsViewmodelProvider.select((v) => v.order.taxRate));
    final tax = ref
        .watch(orderEditingAddonsViewmodelProvider.select((v) => v.order.tax));
    final total = ref.watch(
        orderEditingAddonsViewmodelProvider.select((v) => v.order.total));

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
            AsyncValueWidget(
              value: ref.watch(provider),
              refreshAction: () => ref.invalidate(provider),
              skipLoadingOnRefresh: true,
              data: (data) {
                if (data.isEmpty) {
                  return const ErrorMessage(message: 'Data is unavailable.');
                }

                return RefreshIndicator(
                  onRefresh: () => ref.refresh(provider.future),
                  child: Column(
                    spacing: 15.h,
                    mainAxisSize: MainAxisSize.min,
                    children: data.map(
                      (e) {
                        final orderItem = ref.read(
                            orderEditingAddonsViewmodelProvider.select(
                                (v) => v.order.getOrderItem(e.addons.data.id)));
                        return OrderItemData(
                          title: e.addons.data.name,
                          nominal: e.addons.data.price,
                          checked: (orderItem?.quantity ?? 0) > 0,
                          qty: (orderItem?.quantity ?? 0),
                          onQtyChange: (qty) => ref
                              .read(
                                  orderEditingAddonsViewmodelProvider.notifier)
                              .setAddonQty(addon: e, qty: qty),
                        );
                      },
                    ).toList(),
                  ),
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
