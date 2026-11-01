import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';

class PrinterStatus extends ConsumerWidget {
  const PrinterStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(getPrinterStatusProvider).when(
          data: (data) => SystemStatusRow(
            name: 'Printer',
            status: data,
          ),
          loading: () => const SystemStatusRow(
            name: 'Printer',
            status: 'Loading...',
          ),
          error: (error, stackTrace) => SystemStatusRow(
            name: 'Printer',
            status: error.toString(),
          ),
        );
  }
}
