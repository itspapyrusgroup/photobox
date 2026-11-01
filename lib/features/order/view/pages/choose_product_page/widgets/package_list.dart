import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/package_card.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class PackageList extends ConsumerWidget {
  const PackageList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeServiceId =
        ref.watch(orderViewmodelProvider.select((v) => v.activeServiceId));
    final packages = ref.watch(getServicePackagesProvider.select((v) => v
        .valueOrNull
        ?.firstWhereOrNull((service) => service.serviceId == activeServiceId)
        ?.packages));

    if (packages == null || packages.isEmpty) {
      return const ErrorMessage(message: 'Data is unavailable.');
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 30).h,
      clipBehavior: Clip.none,
      child: Row(
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: packages.map((i) => PackageCard(package: i)).toList(),
      ),
    );
  }
}
