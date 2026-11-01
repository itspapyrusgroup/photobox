import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';

class AppVersion extends ConsumerWidget {
  const AppVersion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(getAppVersionProvider).when(
          loading: () => const SystemStatusRow(
            name: 'App Version',
            status: 'Loading...',
          ),
          error: (error, stackTrace) => SystemStatusRow(
            name: 'App Version',
            status: error.toString(),
          ),
          data: (data) => SystemStatusRow(
            name: 'App Version',
            status: data,
          ),
        );
  }
}
