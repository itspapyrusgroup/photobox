import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/camera.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_capture_button.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_timer.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_viewfinder.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/dedicated_camera_viewfinder.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/linux_gphoto2_viewfinder.dart';
import 'package:papyrusphotobox/features/system_status/repository/system_status_repository.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';
import 'package:papyrusphotobox/features/camera/edsdk_camera.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';

class CameraView extends ConsumerWidget {
  const CameraView({super.key});

  Future<void> _capture(WidgetRef ref) async {
    final internetConnected = ref
            .read(networkStatusViewmodelProvider(NetworkType.internet))
            .valueOrNull
            ?.isConnected ==
        true;
    if (!internetConnected) {
      ScaffoldMessenger.of(ref.context).showSnackBar(
        const SnackBar(
          content: Text('Internet tidak terhubung. Foto belum bisa diambil.'),
        ),
      );
      return;
    }

    try {
      if (isWindowsPlatform && !ref.read(edsdkCameraConnectedProvider)) {
        await const EdsdkCamera().connect();
        ref.read(edsdkCameraConnectedProvider.notifier).state = true;
      } else if (isWebPlatform &&
          !ref.read(webGPhoto2CameraConnectedProvider)) {
        await const WebGPhoto2Camera().connect();
        ref.read(webGPhoto2CameraConnectedProvider.notifier).state = true;
      }
    } catch (error) {
      ScaffoldMessenger.of(ref.context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('Kamera belum bisa terhubung: $error')),
        );
      return;
    }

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
    ref.listen(captureErrorProvider, (_, error) {
      if (error == null) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
    });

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
    final internetStatus = ref.watch(
      networkStatusViewmodelProvider(NetworkType.internet),
    );
    final isInternetConnected = internetStatus.valueOrNull?.isConnected == true;

    final isIntegratedCameraReady = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.camController?.value.isInitialized == true));
    final isEdsdkCameraConnected = isWindowsPlatform
        ? ref.watch(edsdkCameraConnectedProvider)
        : false;
    final linuxCameraStatus =
        isLinuxPlatform ? ref.watch(linuxGPhoto2CameraStatusProvider) : null;
    final isLinuxGPhoto2CameraAvailable =
        linuxCameraStatus?.valueOrNull == true;
    final isDedicatedCameraAvailable = isWebPlatform || isWindowsPlatform
        ? null
        : ref.watch(
            getDedicatedCameraStatusProvider.select((v) => v.valueOrNull));
    final isWebGPhoto2CameraConnected =
        ref.watch(webGPhoto2CameraConnectedProvider);
    final useDedicatedCamera = !isWebPlatform &&
        !isWindowsPlatform &&
        !isLinuxGPhoto2CameraAvailable &&
        isDedicatedCameraAvailable == true;

    if (isLinuxPlatform &&
        (linuxCameraStatus!.isLoading ||
            (!isLinuxGPhoto2CameraAvailable &&
                isDedicatedCameraAvailable == null))) {
      return const Center(
        child: FullscreenProgressIndicator(
          text: 'Memeriksa kamera...',
        ),
      );
    }

    if (!isWebPlatform &&
        !isLinuxPlatform &&
        !isWindowsPlatform &&
        isDedicatedCameraAvailable == null) {
      return const Center(
        child: FullscreenProgressIndicator(
          text: 'Memeriksa kamera...',
        ),
      );
    }

    if (isLinuxPlatform &&
        !isLinuxGPhoto2CameraAvailable &&
        isDedicatedCameraAvailable != true) {
      final error = linuxCameraStatus!.error;
      return Center(
        child: ErrorMessage(
          message: error == null
              ? 'Kamera tidak terdeteksi. Pastikan kamera menyala dan kabel USB terpasang.'
              : 'Kamera tidak bisa diakses: $error',
        ),
      );
    }

    final canTakePhoto = !isPhotosQuotaReached &&
        (isWindowsPlatform ||
            isWebPlatform ||
            isEdsdkCameraConnected ||
            isLinuxGPhoto2CameraAvailable ||
            useDedicatedCamera ||
            (isWebPlatform
                ? isWebGPhoto2CameraConnected
                : isIntegratedCameraReady));
    final showCaptureCountdown = canTakePhoto && isCaptureCountdownRunning;
    final showCaptureButton = isSessionActive &&
        isInternetConnected &&
        canTakePhoto &&
        (capturedPhotosCount == 0 || !continuousCapturing) &&
        !isCaptureCountdownRunning &&
        !isCapturing &&
        !isPreviewing;

    return Stack(
      fit: StackFit.expand,
      children: [
        isWebPlatform || isWindowsPlatform
            ? const Positioned.fill(
                child: RepaintBoundary(child: CameraViewfinder()),
              )
            : RepaintBoundary(
                child: useDedicatedCamera
                    ? const DedicatedCameraViewfinder()
                    : isLinuxGPhoto2CameraAvailable
                        ? const LinuxGPhoto2Viewfinder()
                        : const Center(child: CameraViewfinder()),
              ),
        if (showCaptureCountdown)
          Center(child: CameraTimer(seconds: remainingCaptureSeconds)),
        // Kilatan blitz setiap kali foto mulai diambil.
        Positioned.fill(child: CameraFlash(trigger: isCapturing)),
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
        if (!isInternetConnected)
          Positioned(
            left: 24.h,
            right: 24.h,
            bottom: 48.h,
            child: Text(
              internetStatus.isLoading
                  ? 'Memeriksa koneksi internet...'
                  : 'Internet terputus. Sambungkan internet untuk mengambil foto.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyColors.white,
                fontSize: 20.h,
                fontWeight: FontWeight.w600,
                shadows: const [
                  Shadow(color: Colors.black87, blurRadius: 8),
                ],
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
