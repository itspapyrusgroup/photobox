import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class SelectedVoucherCard extends ConsumerWidget {
  const SelectedVoucherCard({
    super.key,
    required this.voucher,
  });

  final PromotionModel voucher;

  void _unapplyVoucher(WidgetRef ref) {
    ref.read(orderViewmodelProvider.notifier).setVoucher(null);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(20).h,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFFF7D7C3), Color(0xFFBB94DB)],
        ),
        borderRadius: BorderRadius.circular(6).h,
      ),
      child: Column(
        spacing: 15.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${voucher.voucherCode ?? voucher.name} applied',
                  style: TextStyle(
                    color: const Color(0xFF5F5F5F),
                    fontSize: 18.h,
                    fontWeight: FontWeight.w400,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              Pressable(
                onTap: () => _unapplyVoucher(ref),
                child: Text(
                  'remove',
                  style: TextStyle(
                    color: MyColors.white,
                    fontSize: 18.h,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.underline,
                    decorationColor: MyColors.white,
                    decorationThickness: 1.h,
                  ),
                ),
              ),
            ],
          ),
          Text(
            voucher.discountType.toUpperCase() == 'NOMINAL'
                ? voucher.discountValue.toIdr
                : '${voucher.discountValue.round()}%${voucher.maxDiscount != null ? ' (up to ${voucher.maxDiscount!.toIdr})' : ''}',
            style: TextStyle(
              color: MyColors.raisiniBlack,
              fontSize: 20.h,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
