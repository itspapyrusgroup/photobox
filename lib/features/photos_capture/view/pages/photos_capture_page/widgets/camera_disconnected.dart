import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class CameraDisconnected extends ConsumerWidget {
  const CameraDisconnected({super.key});

  Future<void> _reconnect(WidgetRef ref) async {
    final res =
        await ref.read(reconnectCameraViewmodelProvider.notifier).reconnect();
    res.fold(
      (_) => showConfirmationDialog(
        context: ref.context,
        title: 'Camera still unavailable',
        subtitle:
            'We could not reconnect to the camera. Check that it is powered on and connected, then try again.',
        proceedText: 'OK',
        onProceed: (dialogContext) => dialogContext.pop(),
      ),
      (r) {
        // Resume session
        ref
            .read(photosCaptureViewmodelProvider.notifier)
            .startSessionTimer(resumeSession: true);

        final isContinuousCapturing =
            ref.read(photosCaptureViewmodelProvider).continuousCapturing;
        final hasPhotos = ref
            .read(photosCaptureViewmodelProvider)
            .capturedPhotoPaths
            .isNotEmpty;
        if (isContinuousCapturing && hasPhotos) {
          // Resume capturing
          ref
              .read(photosCaptureViewmodelProvider.notifier)
              .startCaptureWithTimer();
        }
      },
    );
  }

  Future<void> _cancelSession(WidgetRef ref) async {
    showConfirmationDialog(
      context: ref.context,
      title: 'Countion!',
      subtitle:
          'Are you sure you want to cancel your session? Your captured photos will not be saved.',
      proceedText: 'CANCEL SESSION',
      cancelText: 'CONTINUE SESSION',
      onProceed: (dialogContext) {
        dialogContext.pop();
        ref.context.pop();
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isReconnecting =
        ref.watch(reconnectCameraViewmodelProvider).isLoading;

    return Padding(
      padding: const EdgeInsets.all(30).h,
      child: Column(
        spacing: 30.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Uhh ohh!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.lightWisteria,
              fontSize: 40.h,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'The camera is disconnected. Please make sure the cable is plugged in and the camera server is running. Then press RECONNECT.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.mineSharft,
              fontSize: 20.h,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            width: 400.h,
            child: Column(
              spacing: 15.h,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ThemedButton.primary(
                  onPressed: isReconnecting ? null : () => _reconnect(ref),
                  title: isReconnecting ? 'RECONNECTING...' : 'RECONNECT',
                ),
                ThemedButton.secondary(
                  onPressed: () => _cancelSession(ref),
                  title: 'CANCEL SESSION',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
