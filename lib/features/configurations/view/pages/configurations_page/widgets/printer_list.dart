import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/device_card.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';

class PrinterList extends ConsumerWidget {
  const PrinterList({super.key});

  void _onConnectPressed(WidgetRef ref, String printer) {
    ref.read(configurationsViewmodelProvider.notifier).setUsedPrinter(printer);
  }

  void _onDisconnectPressed(WidgetRef ref) {
    ref.read(configurationsViewmodelProvider.notifier).setUsedPrinter(null);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getPrintersProvider;
    final usedPrinter =
        ref.watch(configurationsViewmodelProvider.select((s) => s.usedPrinter));

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      data: (data) {
        if (data.isEmpty) {
          return const ErrorMessage(message: 'No devices found.');
        }

        return ListView.separated(
          shrinkWrap: true,
          itemCount: data.length,
          itemBuilder: (context, index) => DeviceCard(
            name: data[index],
            isUsed: data[index] == usedPrinter,
            onConnectPressed: () => _onConnectPressed(ref, data[index]),
            onDisconnectPressed: () => _onDisconnectPressed(ref),
          ),
          separatorBuilder: (_, __) => SizedBox(height: 15.h),
          physics: const NeverScrollableScrollPhysics(),
        );
      },
    );
  }
}
