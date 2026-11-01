import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/system_status/repository/system_status_repository.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';

class LocalNetworkStatus extends ConsumerWidget {
  const LocalNetworkStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(networkStatusViewmodelProvider(NetworkType.wifi)).when(
          data: (data) => SystemStatusRow(
            name: 'Local Network',
            status: data.isConnected
                ? 'Connected (${data.latency}ms)'
                : 'Disconnected',
            statusStyle: TextStyle(
              color: data.isConnected ? null : const Color(0xFFf48395),
            ),
          ),
          loading: () => const SystemStatusRow(
            name: 'Local Network',
            status: 'Loading...',
          ),
          error: (error, stackTrace) => SystemStatusRow(
            name: 'Local Network',
            status: error.toString(),
          ),
        );
  }
}
