import 'package:flutter/material.dart';
import 'package:flutter_mjpeg/flutter_mjpeg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';

class DedicatedCameraViewfinder extends ConsumerWidget {
  const DedicatedCameraViewfinder({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cameraApiBaseUrl =
        ref.read(configurationsNotifierProvider).environment.cameraApiUrl;
    final rotationDegrees = ref.watch(configurationsViewmodelProvider
        .select((s) => s.cameraRotation.degrees));
    final isCameraConnected = ref.watch(getCameraStatusProvider) is AsyncData;

    return Mjpeg(
      key: const ValueKey('DedicatedCameraViewfinder-Mjpeg'),
      stream: '$cameraApiBaseUrl/stream?rotation=$rotationDegrees',
      isLive: isCameraConnected,
      loading: (_) => const FullscreenProgressIndicator(
        text: 'Menyiapkan kamera...',
      ),
      error: (context, error, stackTrace) {
        debugPrint('[dedicated_camera_viewfinder.dart] $error');
        return const Center(
          child: ErrorMessage(message: 'Tampilan kamera gagal dimuat.'),
        );
      },
      fit: BoxFit.contain,
    );
  }
}
