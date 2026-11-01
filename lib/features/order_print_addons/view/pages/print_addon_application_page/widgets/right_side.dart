import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/print_addon_application_page/widgets/application_summary.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/print_addon_application_page/widgets/submit_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class RightSide extends ConsumerWidget {
  const RightSide({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photoPaperQuota = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.photoPaperQuota));
    final stickerQuota = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.stickerQuota));
    final keyChainQuota = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.keyChainQuota));
    final posterQuota = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.posterQuota));

    final appliedPhotoPaperQty = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.appliedPhotoPaperQty));
    final appliedStickerQty = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.appliedStickerQty));
    final appliedKeyChainQty = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.appliedKeyChainQty));
    final appliedPosterQty = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.appliedPosterQty));

    return MyCard(
      padding: const EdgeInsets.all(30).h,
      child: Column(
        spacing: 30.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Summary',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24.h,
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Column(
              spacing: 10.h,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'You have following add-ons available.',
                  style: TextStyle(
                    color: MyColors.mineSharft,
                    fontSize: 18.h,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                if (photoPaperQuota > 0)
                  ApplicationSummary(
                    taken: appliedPhotoPaperQty,
                    available: photoPaperQuota,
                    title: 'Photo paper',
                  ),
                if (stickerQuota > 0)
                  ApplicationSummary(
                    taken: appliedStickerQty,
                    available: stickerQuota,
                    title: 'Sticker',
                  ),
                if (keyChainQuota > 0)
                  ApplicationSummary(
                    taken: appliedKeyChainQty,
                    available: keyChainQuota,
                    title: 'Key chain',
                  ),
                if (posterQuota > 0)
                  ApplicationSummary(
                    taken: appliedPosterQty,
                    available: posterQuota,
                    title: 'Poster',
                  ),
                const Spacer(),
                const SubmitButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
