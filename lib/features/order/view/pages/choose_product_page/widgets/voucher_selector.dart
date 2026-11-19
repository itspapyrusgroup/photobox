import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order/model/order_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/voucher_option.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/voucher_use_by_code.dart';
import 'package:papyrusphotobox/features/order/view/widgets/my_divider.dart';
import 'package:papyrusphotobox/features/order/view/widgets/section_header.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class VoucherSelector extends ConsumerStatefulWidget {
  const VoucherSelector({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _VoucherSelectorState();
}

class _VoucherSelectorState extends ConsumerState<VoucherSelector> {
  PromotionModel? activeVoucher;

  @override
  void initState() {
    super.initState();
    final voucher =
        ref.read(orderViewmodelProvider.select((v) => v.order.voucher));
    setState(() => activeVoucher = voucher);
  }

  void _setActiveVoucher(PromotionModel voucher) {
    setState(() => activeVoucher = voucher);
  }

  void _selectVoucher() {
    if (activeVoucher == null) return;

    ref.read(orderViewmodelProvider.notifier)
      ..setVoucher(activeVoucher!)
      ..setUi(OrderViewmodelStateModelUi.form);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'Vouchers'),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              spacing: 30.h,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                VoucherUseByCode(onVoucherFound: _setActiveVoucher),
                if (activeVoucher != null) ...[
                  const MyDivider(),
                  Column(
                    spacing: 15.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Applied Voucher',
                        style: TextStyle(
                          color: const Color(0xFF5F5F5F),
                          fontSize: 18.h,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      VoucherOption(
                        voucher: activeVoucher!,
                        isSelected: true,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
        Column(
          spacing: 15.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ThemedButton.primary(
              onPressed: activeVoucher == null ? null : () => _selectVoucher(),
              title: 'SAVE',
              overrideEnabledBackgroundColor: MyColors.lightWisteria,
            ),
            ThemedButton.secondary(
              onPressed: () => ref
                  .read(orderViewmodelProvider.notifier)
                  .setUi(OrderViewmodelStateModelUi.form),
              title: 'CANCEL',
            ),
          ],
        )
      ],
    );
  }
}
