import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class ServiceSelector extends ConsumerWidget {
  const ServiceSelector({super.key});

  void _setActiveService(WidgetRef ref, int id) {
    ref.read(orderViewmodelProvider.notifier).setActiveService(id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeServiceId =
        ref.watch(orderViewmodelProvider.select((v) => v.activeServiceId));
    final services = ref.watch(getServicePackagesProvider).valueOrNull;

    if (services == null || services.isEmpty) {
      return const ErrorMessage(message: 'Data belum tersedia.');
    }

    return Center(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 30.h,
          mainAxisSize: MainAxisSize.min,
          children: services.map(
            (item) {
              if (item.serviceId == activeServiceId) {
                return ThemedButton.primary(
                  title: item.serviceName,
                  onPressed: () => _setActiveService(ref, item.serviceId),
                );
              }

              return ThemedButton.secondary(
                title: item.serviceName,
                overrideTextStyle: const TextStyle(
                  color: MyColors.lightWisteria,
                ),
                onPressed: () => _setActiveService(ref, item.serviceId),
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
