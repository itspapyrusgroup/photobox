import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/features/order/model/order_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/payment_method_selector_lite.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/selected_voucher_card.dart';
import 'package:papyrusphotobox/features/order/view/widgets/section_header.dart';
import 'package:papyrusphotobox/features/order/view/widgets/my_divider.dart';
import 'package:papyrusphotobox/features/order/view/widgets/order_item_data.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class OrderSummary extends ConsumerWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addons =
        ref.watch(orderViewmodelProvider.select((v) => v.order.addOns));
    final selectedPackage =
        ref.watch(orderViewmodelProvider.select((v) => v.order.package));
    final selectedVoucher =
        ref.watch(orderViewmodelProvider.select((v) => v.order.voucher));

    final subtotal =
        ref.watch(orderViewmodelProvider.select((v) => v.order.subtotal));
    final promotionDiscount = ref
        .watch(orderViewmodelProvider.select((v) => v.order.promotionDiscount));
    final voucherDiscount = ref
        .watch(orderViewmodelProvider.select((v) => v.order.voucherDiscount));
    final taxRate =
        ref.watch(orderViewmodelProvider.select((v) => v.order.taxRate));
    final tax = ref.watch(orderViewmodelProvider.select((v) => v.order.tax));
    final total =
        ref.watch(orderViewmodelProvider.select((v) => v.order.total));

    if (selectedPackage == null) {
      return const ErrorMessage(message: 'Data belum tersedia.');
    }

    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'Rincian pesanan'),
        Column(
          spacing: 15.h,
          mainAxisSize: MainAxisSize.min,
          children: [
            OrderItemData(
              title: selectedPackage.packageName,
              nominal: selectedPackage.price,
            ),
            ...addons.map(
              (addon) => OrderItemData(
                title: addon.name,
                nominal: addon.price,
                checked: addon.quantity > 0,
                checkedIcon: _addonIcon(addon.name),
                qty: addon.quantity,
                onQtyChange: (qty) => ref
                    .read(orderViewmodelProvider.notifier)
                    .setAddonQty(addonId: addon.id, qty: qty),
              ),
            ),
            // const SizedBox.shrink(), // To double the spacing of the column
            // const OrderItem(
            //   title: 'Regular print',
            //   nominal: 0,
            // ),
            // const OptionalOrderItem(
            //   title: 'Add-on Stiker Print',
            //   nominal: 20000,
            // ),
            // const OptionalOrderItem(
            //   title: 'Add-on Key Chain',
            //   nominal: 15000,
            // ),
            const MyDivider(),
            SectionHeader(
              title: 'Diskon',
              buttonTitle: 'Pakai voucher',
              onButtonPressed: () => ref
                  .read(orderViewmodelProvider.notifier)
                  .setUi(OrderViewmodelStateModelUi.vouchers),
            ),
            if (selectedVoucher != null)
              SelectedVoucherCard(
                voucher: selectedVoucher,
              ),
            const MyDivider(),
            OrderItemData(
              title: 'Subtotal',
              nominal: subtotal,
            ),
            if (promotionDiscount > 0)
              OrderItemData(
                title: 'Diskon promo',
                nominal: -promotionDiscount,
              ),
            if (voucherDiscount > 0)
              OrderItemData(
                title: 'Diskon voucher',
                nominal: -voucherDiscount,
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
        SectionHeader(
          title: 'Pembayaran',
          buttonTitle: 'Lihat semua',
          onButtonPressed: () => ref
              .read(orderViewmodelProvider.notifier)
              .setUi(OrderViewmodelStateModelUi.paymentMethods),
        ),
        const PaymentMethodSelectorLite(),
      ],
    );
  }

  IconData _addonIcon(String name) {
    final normalizedName = name.toLowerCase();
    if (normalizedName.contains('cetak')) return Icons.print_outlined;
    if (normalizedName.contains('durasi') ||
        normalizedName.contains('edit')) {
      return Icons.timer_outlined;
    }
    if (normalizedName.contains('pose')) return Icons.camera_alt_outlined;
    return Icons.add_circle_outline;
  }
}
