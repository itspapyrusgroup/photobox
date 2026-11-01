import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';

class OperatingSystem extends ConsumerWidget {
  const OperatingSystem({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SystemStatusRow(
      name: 'Operating System',
      status: ref.watch(getOperatingSystemVersionProvider),
    );
  }
}
