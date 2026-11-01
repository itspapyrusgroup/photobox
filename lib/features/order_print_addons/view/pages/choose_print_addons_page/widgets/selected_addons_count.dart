import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class SelectedAddonsCount extends ConsumerWidget {
  const SelectedAddonsCount({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedAddonsCount = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.order.addOns.length));

    return Text(
      '$selectedAddonsCount add-ons selected',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: MyColors.lightWisteria,
        fontSize: 24.h,
        fontWeight: FontWeight.w300,
        height: 35 / 24,
        shadows: textShadow,
      ),
    );
  }
}
