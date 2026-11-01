import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/features/order/view/pages/order_package_status_page/order_package_status_page.dart';

class OnlinePaymentBody extends ConsumerWidget {
  const OnlinePaymentBody({
    super.key,
    required this.status,
  });

  final OrderPackageStatusPageStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifMethod = ref
        .watch(branchNotifierProvider.select((v) => v?.notificationMethods))
        ?.toLowerCase();

    final title = switch (status) {
      OrderPackageStatusPageStatus.pending => 'Yiippyy!',
      OrderPackageStatusPageStatus.paid => 'Yiippyy!',
      OrderPackageStatusPageStatus.failed => 'Uhh ohh!',
    };
    final subtitle = switch (status) {
      OrderPackageStatusPageStatus.pending =>
        'Payment information has been sent to your $notifMethod.\nCheck your $notifMethod immediately.',
      OrderPackageStatusPageStatus.paid =>
        'Payment has been accepted. Prepare your poses!',
      OrderPackageStatusPageStatus.failed =>
        'Order failed. Please make a new order.',
    };

    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFFf48395),
            fontSize: 40.h,
            fontWeight: FontWeight.w700,
            shadows: textShadow,
          ),
        ),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.oldLavender,
            fontSize: 20.h,
            fontWeight: FontWeight.w500,
            shadows: textShadow,
          ),
        ),
      ],
    );
  }
}
