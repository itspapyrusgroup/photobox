import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/order_print_addons/model/package_addon_model.dart';
import 'package:papyrusphotobox/features/order_print_addons/view/pages/choose_print_addons_page/widgets/print_addon_card.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class PrintAddonList extends ConsumerWidget {
  const PrintAddonList({super.key});

  void _onActionPressed(
    WidgetRef ref,
    PackageAddonModel addon,
    bool isAdded,
  ) {
    ref
        .read(orderPrintAddonsViewmodelProvider.notifier)
        .setAddonQty(addon: addon, qty: isAdded ? 1 : 0);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getPrintAddonsProvider;

    final addons = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.order.addOns.map((e) => e.id)));

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      data: (data) => RefreshIndicator(
        onRefresh: () => ref.refresh(provider.future),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 30).h,
          clipBehavior: Clip.none,
          child: Row(
            spacing: 30.h,
            mainAxisSize: MainAxisSize.min,
            children: data
                .map((e) => PrintAddonCard(
                      name: e.addons.data.name,
                      description: e.addons.data.description,
                      isAdded: addons.contains(e.addons.data.id),
                      onActionPressed: (newIsAdded) =>
                          _onActionPressed(ref, e, newIsAdded),
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }
}
