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
        title: 'Kamera masih belum tersambung',
        subtitle:
            'Kamera belum bisa disambungkan ulang. Pastikan kamera menyala dan kabel USB terpasang, lalu coba lagi.',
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
      title: 'Batalkan sesi?',
      subtitle:
          'Foto yang sudah diambil tidak akan disimpan.',
      proceedText: 'Batalkan sesi',
      cancelText: 'Lanjutkan sesi',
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
            'Kamera terputus',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.lightWisteria,
              fontSize: 40.h,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'Pastikan kamera menyala dan kabel USB terpasang, lalu tekan Sambungkan ulang. Kalau tetap gagal, panggil petugas.',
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
                  title: isReconnecting ? 'Menyambungkan...' : 'Sambungkan ulang',
                ),
                ThemedButton.secondary(
                  onPressed: () => _cancelSession(ref),
                  title: 'Batalkan sesi',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
