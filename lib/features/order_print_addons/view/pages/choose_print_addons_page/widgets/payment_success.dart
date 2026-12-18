import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/print_addon_card.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class PaymentSuccess extends ConsumerWidget {
  const PaymentSuccess({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final boughtAddons = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.order.addOns));

    return Column(
      spacing: 50.h,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Pembayaran berhasil!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFFf48395),
            fontSize: 40.h,
            fontWeight: FontWeight.w700,
            shadows: textShadow,
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 30).h,
          clipBehavior: Clip.none,
          child: Row(
            spacing: 30.h,
            mainAxisSize: MainAxisSize.min,
            children: boughtAddons
                .map((e) => SizedBox(
                      width: 450.h,
                      child: PrintAddonCard(
                        name: e.addon.addons.data.name,
                        description: e.addon.addons.data.description,
                      ),
                    ))
                .toList(),
          ),
        ),
        SizedBox(
          width: 800.h,
          child: ThemedButton.primary(
            onPressed: () =>
                context.goNamed(AppPaths.printAddonApplication.path),
            title: 'Pasang add-on',
          ),
        ),
      ],
    );
  }
}
