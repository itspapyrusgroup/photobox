import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/camera.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_capture_button.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_timer.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_viewfinder.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/dedicated_camera_viewfinder.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class CameraView extends ConsumerWidget {
  const CameraView({super.key});

  Future<void> _capture(WidgetRef ref) async {
    ref.read(photosCaptureViewmodelProvider.notifier).startCaptureWithTimer();
  }

  KeyEventResult _onKeyEvent(WidgetRef ref, KeyEvent event) {
    if (event is KeyDownEvent && cameraKeyEvents.contains(event.logicalKey)) {
      _capture(ref);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final continuousCapturing = ref.watch(
        photosCaptureViewmodelProvider.select((v) => v.continuousCapturing));
    final remainingCaptureSeconds = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.remainingCaptureSeconds));
    final capturedPhotosCount = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.capturedPhotoPaths.length));

    final isSessionActive = ref
        .watch(photosCaptureViewmodelProvider.select((v) => v.isSessionActive));
    final isPhotosQuotaReached = ref.watch(
        photosCaptureViewmodelProvider.select((v) => v.isPhotosQuotaReached));
    final isCaptureCountdownRunning = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.isCaptureCountdownRunning));
    final isCapturing =
        ref.watch(photosCaptureViewmodelProvider.select((v) => v.isCapturing));
    final isPreviewing =
        ref.watch(photosCaptureViewmodelProvider.select((v) => v.isPreviewing));

    final isIntegratedCameraReady = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.camController?.value.isInitialized == true));
    final isDedicatedCameraAvailable = ref
        .watch(getDedicatedCameraStatusProvider.select((v) => v.valueOrNull));
    final isWebGPhoto2CameraConnected =
        ref.watch(webGPhoto2CameraConnectedProvider);
    final useDedicatedCamera =
        !isWebPlatform && isDedicatedCameraAvailable == true;

    if (!isWebPlatform && isDedicatedCameraAvailable == null) {
      return const Center(
        child: FullscreenProgressIndicator(
          text: 'Checking camera availability...',
        ),
      );
    }

    final canTakePhoto = !isPhotosQuotaReached &&
        (useDedicatedCamera ||
            (isWebPlatform
                ? isWebGPhoto2CameraConnected
                : isIntegratedCameraReady));
    final showCaptureCountdown = canTakePhoto && isCaptureCountdownRunning;
    final showCaptureButton = isSessionActive &&
        canTakePhoto &&
        (capturedPhotosCount == 0 || !continuousCapturing) &&
        !isCaptureCountdownRunning &&
        !isCapturing &&
        !isPreviewing;

    return Stack(
      fit: StackFit.expand,
      children: [
        useDedicatedCamera
            ? const DedicatedCameraViewfinder()
            : const Center(child: CameraViewfinder()),
        if (showCaptureCountdown)
          Center(child: CameraTimer(seconds: remainingCaptureSeconds)),
        if (showCaptureButton)
          Positioned.fill(
            top: null,
            bottom: 160.h,
            child: Center(
              child: Focus(
                autofocus: true,
                onKeyEvent: (node, event) => _onKeyEvent(ref, event),
                child: CameraCaptureButton(
                  onTap: () => _capture(ref),
                  startMode: capturedPhotosCount == 0,
                ),
              ),
            ),
          ),
        if (isCapturing)
          Center(
            child: SizedBox(
              height: 120.h,
              width: 120.h,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10).h,
                  color: MyColors.white,
                ),
                child: const InlineProgressIndicator(),
              ),
            ),
          ),
      ],
    );
  }
}
