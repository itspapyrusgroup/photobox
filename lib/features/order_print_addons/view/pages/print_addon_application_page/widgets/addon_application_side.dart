import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/print_addon_application_page/widgets/print_addon_settings_card.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class AddonApplicationSide extends ConsumerWidget {
  const AddonApplicationSide({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canvases = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.applications));

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        spacing: 20.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: canvases
            .map(
              (e) => PrintAddonSettingsCard(
                key: ValueKey(e.photoId),
                photoUrl: e.photoUrl,
                initialPhotoPaperQty: e.photoPaperQty,
                initialStickerQty: e.stickerQty,
                initialKeyChainQty: e.keyChainQty,
                initialPosterQty: e.posterQty,
                onPhotoPaperQtyChanged: (qty) => ref
                    .read(orderPrintAddonsViewmodelProvider.notifier)
                    .setAddonApplication(
                      photoId: e.photoId,
                      printType: PrintType.photoPaper,
                      qty: qty,
                    ),
                onStickerQtyChanged: (qty) => ref
                    .read(orderPrintAddonsViewmodelProvider.notifier)
                    .setAddonApplication(
                      photoId: e.photoId,
                      printType: PrintType.sticker,
                      qty: qty,
                    ),
                onKeyChainQtyChanged: (qty) => ref
                    .read(orderPrintAddonsViewmodelProvider.notifier)
                    .setAddonApplication(
                      photoId: e.photoId,
                      printType: PrintType.keyChain,
                      qty: qty,
                    ),
                onPosterQtyChanged: (qty) => ref
                    .read(orderPrintAddonsViewmodelProvider.notifier)
                    .setAddonApplication(
                      photoId: e.photoId,
                      printType: PrintType.poster,
                      qty: qty,
                    ),
              ),
            )
            .toList(),
      ),
    );
  }
}
