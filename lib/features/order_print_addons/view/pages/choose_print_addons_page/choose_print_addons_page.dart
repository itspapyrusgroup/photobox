import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/addons_title.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/payment_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/print_addon_list.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/print_without_addon_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/selected_addons_count.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class ChoosePrintAddonsPage extends ConsumerWidget {
  const ChoosePrintAddonsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPrintAddonsFromPackagePurchase = ref.watch(
        photoboothWorkflowViewmodelProvider
            .select((v) => v.transaction.addonPrints.isNotEmpty));
    final isGoingToOrderAddons = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.order.addOns.isNotEmpty));

    return PageWrapper(
      padding: const EdgeInsets.all(30).h,
      child: Column(
        spacing: 50.h,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AddonsTitle(),
          const PrintAddonList(),
          SizedBox(
            width: 600.h,
            child: Column(
              spacing: 30.h,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SelectedAddonsCount(),
                const PaymentButton(),
                if (!isGoingToOrderAddons) ...[
                  Divider(
                    color: const Color(0xFF303030).withValues(alpha: .3),
                    thickness: 1.h,
                    height: 1.h,
                  ),
                  if (hasPrintAddonsFromPackagePurchase)
                    ThemedButton.secondary(
                      onPressed: () =>
                          context.goNamed(AppPaths.printAddonApplication.path),
                      title: 'CONTINUE WITH EXISTING ADD-ONS',
                    )
                  else
                    const PrintWithoutAddonButton(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
