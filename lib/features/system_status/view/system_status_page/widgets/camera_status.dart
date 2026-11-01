import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/system_status_row.dart';

class CameraStatus extends ConsumerWidget {
  const CameraStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(getCameraStatusProvider).when(
          data: (data) => SystemStatusRow(
            name: 'Camera',
            status: data.camera.model,
          ),
          loading: () => const SystemStatusRow(
            name: 'Camera',
            status: 'Loading...',
          ),
          error: (error, stackTrace) => SystemStatusRow(
            name: 'Camera',
            status: error.toString(),
          ),
        );
  }
}
