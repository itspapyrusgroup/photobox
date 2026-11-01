import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/providers/device_notifier.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';

class DeviceName extends ConsumerWidget {
  const DeviceName({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final device =
        ref.watch(deviceNotifierProvider.select((v) => v?.deviceName));

    return SystemStatusRow(
      name: 'Device Name',
      status: device ?? 'Unknown',
    );
  }
}
