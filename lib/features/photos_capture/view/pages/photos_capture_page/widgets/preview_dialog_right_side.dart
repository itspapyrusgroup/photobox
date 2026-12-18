import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/constants/camera.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/button.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/preview_timer.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class PreviewDialogRightSide extends ConsumerWidget {
  const PreviewDialogRightSide({super.key});

  void _recapture(WidgetRef ref) {
    ref.read(photosCaptureViewmodelProvider.notifier).recaptureLastPhoto();
  }

  void _skipPreview(WidgetRef ref) {
    ref.read(photosCaptureViewmodelProvider.notifier).stopPreviewing();
  }

  KeyEventResult _onKeyEvent(WidgetRef ref, KeyEvent event) {
    if (event is KeyDownEvent && cameraKeyEvents.contains(event.logicalKey)) {
      _skipPreview(ref);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPortrait =
        MediaQuery.orientationOf(context) == Orientation.portrait;

    final remainingPreviewSeconds = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.remainingPreviewSeconds));
    final canRecapture = ref.watch(
        photosCaptureViewmodelProvider.select((v) => !v.isRetakeQuotaReached));

    if (isPortrait) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PreviewTimer(
            seconds: remainingPreviewSeconds,
            fontSize: 196.h,
          ),
          SizedBox(
            width: 300.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (canRecapture) ...[
                  Button(
                    onPressed: () => _recapture(ref),
                    title: 'Ulangi foto ini',
                    color: StudioColors.ink,
                  ),
                  SizedBox(height: 15.h),
                  Divider(
                    color: const Color(0xFF303030).withValues(alpha: .3),
                    height: 1.h,
                    thickness: 1.h,
                  ),
                  SizedBox(height: 15.h),
                ],
                Focus(
                  autofocus: true,
                  onKeyEvent: (node, event) => _onKeyEvent(ref, event),
                  child: Button(
                    onPressed: () => _skipPreview(ref),
                    title: 'Lanjut',
                    color: StudioColors.ink,
                    filled: true,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        Expanded(
          child: Center(
            // Angka sisa waktu ikut mengecil bila ruang kolom ini tidak cukup (tidak menimpa tombol di bawahnya).
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: PreviewTimer(seconds: remainingPreviewSeconds),
            ),
          ),
        ),
        SizedBox(height: 30.h),
        if (canRecapture) ...[
          Button(
            onPressed: () => _recapture(ref),
            title: 'Ulangi foto ini',
            color: StudioColors.ink,
          ),
          SizedBox(height: 15.h),
          Divider(
            color: const Color(0xFF303030).withValues(alpha: .3),
            height: 1.h,
            thickness: 1.h,
          ),
          SizedBox(height: 15.h),
        ],
        Button(
          onPressed: () => _skipPreview(ref),
          title: 'Lanjut',
          color: StudioColors.ink,
          filled: true,
        ),
      ],
    );
  }
}
