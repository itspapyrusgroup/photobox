import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';

class VoucherOption extends StatelessWidget {
  const VoucherOption({
    super.key,
    required this.voucher,
    required this.isSelected,
  });

  final PromotionModel voucher;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final isUsable = voucher.status.trim().toUpperCase() == 'ACTIVE';

    return Opacity(
      opacity: isUsable ? 1.0 : .4,
      child: Container(
        padding: const EdgeInsets.all(20).h,
        decoration: BoxDecoration(
          boxShadow: boxShadow,
          color: MyColors.white,
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xFFF7D7C3), Color(0xFFBB94DB)],
                )
              : null,
        ),
        child: Row(
          spacing: 10.h,
          children: [
            Expanded(
              child: Column(
                spacing: 5.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    voucher.discountType.toUpperCase() == 'NOMINAL'
                        ? voucher.discountValue.toIdr
                        : '${voucher.discountValue.round()}%${voucher.maxDiscount != null ? ' (up to ${voucher.maxDiscount!.toIdr})' : ''}',
                    style: TextStyle(
                      color: const Color(0xFF5F5F5F),
                      fontSize: 24.h,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    spacing: 20.h,
                    children: [
                      Text(
                        voucher.name,
                        style: TextStyle(
                          color: const Color(0xFF5F5F5F),
                          fontSize: 18.h,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        voucher.voucherCode ?? voucher.name,
                        style: TextStyle(
                          color: const Color(0xFF5F5F5F),
                          fontSize: 18.h,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    voucher.description ?? '',
                    style: TextStyle(
                      color: const Color(0xFF5F5F5F),
                      fontSize: 16.h,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              spacing: 5.h,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (isUsable)
                  Text(
                    isSelected ? 'Dipakai' : 'Pakai',
                    style: TextStyle(
                      color: const Color(0xFF5F5F5F),
                      fontSize: 16.h,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                if (voucher.timeToExpire != null)
                  Text(
                    voucher.timeToExpire!,
                    style: TextStyle(
                      color: const Color(0xFF5F5F5F),
                      fontSize: 16.h,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
