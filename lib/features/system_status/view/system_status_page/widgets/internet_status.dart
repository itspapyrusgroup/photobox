import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/system_status/repository/system_status_repository.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';

class InternetStatus extends ConsumerWidget {
  const InternetStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(networkStatusViewmodelProvider(NetworkType.internet)).when(
          data: (data) => SystemStatusRow(
            name: 'Internet',
            status: data.isConnected
                ? 'Connected (${data.latency}ms)'
                : 'Disconnected — Check your internet connection',
            statusStyle: TextStyle(
              color: data.isConnected ? null : const Color(0xFFf48395),
            ),
          ),
          loading: () => const SystemStatusRow(
            name: 'Internet',
            status: 'Loading...',
          ),
          error: (error, stackTrace) => SystemStatusRow(
            name: 'Internet',
            status: 'Unable to check internet connection',
            statusStyle: const TextStyle(color: Color(0xFFf48395)),
          ),
        );
  }
}
