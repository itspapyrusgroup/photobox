import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/camera.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/customer_home/view/widgets/home_theme_images_overlay.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/button.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_view.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/captured_photos_header.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/preview_timer.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/submit_button.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class SelfieStudioCapturePage extends ConsumerWidget {
  const SelfieStudioCapturePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPreviewing =
        ref.watch(photosCaptureViewmodelProvider.select((v) => v.isPreviewing));

    return Stack(
      children: [
        const Positioned.fill(child: CameraView()),
        const Positioned.fill(
          child: HomeThemeImagesOverlay(page: 'capture'),
        ),
        const Positioned.fill(bottom: null, child: CapturedPhotosHeader()),
        Positioned(
          right: 30.h,
          bottom: 30.h,
          child: const SubmitButton(),
        ),
        if (isPreviewing)
          const Positioned.fill(
            child: _PreviewCapturedPhototDialog(),
          ),
      ],
    );
  }
}

class _PreviewCapturedPhototDialog extends ConsumerWidget {
  const _PreviewCapturedPhototDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ColoredBox(
      color: MyColors.white,
      child: Padding(
        padding: const EdgeInsets.all(30).h,
        child: Column(
          spacing: 15.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Expanded(child: _CapturedPhoto()),
            const _Footer(),
          ],
        ),
      ),
    );
  }
}

class _CapturedPhoto extends ConsumerWidget {
  const _CapturedPhoto();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lastPhotoPath = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.capturedPhotoPaths.lastOrNull?.filePath));

    final provider = getPhotoBytesProvider(lastPhotoPath);

    return lastPhotoPath == null
        ? const SizedBox.shrink()
        : AsyncValueWidget(
            value: ref.watch(provider),
            refreshAction: () => ref.invalidate(provider),
            skipLoadingOnRefresh: true,
            data: (data) => Image.memory(
              data!.fileBytes,
              height: 640.h,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Image.asset(
                ImageAssets.placeholder,
                height: 640.h,
                fit: BoxFit.cover,
              ),
            ),
          );
  }
}

class _Footer extends ConsumerWidget {
  const _Footer();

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
    final remainingPreviewSeconds = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.remainingPreviewSeconds));
    final canRecapture = ref.watch(
        photosCaptureViewmodelProvider.select((v) => !v.isRetakeQuotaReached));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: PreviewTimer(
            seconds: remainingPreviewSeconds,
            fontSize: 196.h,
          ),
        ),
        SizedBox(
          width: 300.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (canRecapture) ...[
                Button(
                  onPressed: () => _recapture(ref),
                  title: 'RETAKE THIS PHOTO',
                  color: MyColors.lightWisteria,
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
                  title: 'CONTINUE',
                  color: MyColors.turquoiseBlue,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
