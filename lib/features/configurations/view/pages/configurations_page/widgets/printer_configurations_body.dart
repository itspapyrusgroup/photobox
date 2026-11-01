import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/device_card.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/printer_list.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/section.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';

class PrinterConfigurationsBody extends ConsumerWidget {
  const PrinterConfigurationsBody({super.key});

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

    return Column(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Section(
          title: 'Used Printer',
          child: usedPrinter == null
              ? const ErrorMessage(message: 'Not connected to any printer.')
              : DeviceCard(
                  name: usedPrinter,
                  isUsed: true,
                  onConnectPressed: () => _onConnectPressed(ref, usedPrinter),
                  onDisconnectPressed: () => _onDisconnectPressed(ref),
                ),
        ),
        Section(
          title: 'Available Printers',
          onRefreshPressed: () => ref.invalidate(provider),
          child: const PrinterList(),
        ),
      ],
    );
  }
}
