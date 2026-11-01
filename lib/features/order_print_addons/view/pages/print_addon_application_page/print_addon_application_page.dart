import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/print_addon_application_page/widgets/addon_application_side.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/print_addon_application_page/widgets/right_side.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class PrintAddonApplicationPage extends ConsumerWidget {
  const PrintAddonApplicationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photoSubmissionResponse = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.photoSubmissionResponse));
    final hasAddOns = ref.watch(orderPrintAddonsViewmodelProvider.select((v) =>
        v.order.addOns.isNotEmpty || v.transaction.addonPrints.isNotEmpty));

    if (photoSubmissionResponse == null || !hasAddOns) {
      return PageWrapper(
        padding: const EdgeInsets.all(30).h,
        child: const ErrorMessage(
          message: 'You have to purchase addons first.',
        ),
      );
    }

    return PageWrapper(
      padding: const EdgeInsets.all(30).h,
      child: Column(
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Let's apply the addons!",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.turquoiseBlue,
              fontSize: 40.h,
              fontWeight: FontWeight.w700,
              shadows: textShadow,
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Expanded(
                  child: Center(child: AddonApplicationSide()),
                ),
                SizedBox(
                  width: 500.h,
                  child: const RightSide(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
