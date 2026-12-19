import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/base_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_view.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/captured_photo_list.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/captured_photos_header.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/preview_dialog_right_side.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/preview_text.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class RegularCapturePage extends ConsumerWidget {
  const RegularCapturePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPreviewing =
        ref.watch(photosCaptureViewmodelProvider.select((v) => v.isPreviewing));

    return PageWrapper(
      child: Stack(
        fit: StackFit.expand,
        children: [
          const CameraView(),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const CapturedPhotosHeader(),
              SizedBox(
                height: (120 + 30).h,
                child: const CapturedPhotoList(),
              ),
            ],
          ),
          if (isPreviewing)
            const Positioned.fill(
              child: _PreviewCapturedPhotoDialog(),
            ),
        ],
      ),
    );
  }
}

class _PreviewCapturedPhotoDialog extends StatelessWidget {
  const _PreviewCapturedPhotoDialog();

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;

    return ColoredBox(
      color: Theme.of(context).dialogTheme.barrierColor ?? Colors.black54,
      child: BaseDialog(
        children: [
          SizedBox(
            // Portrait: sebesar layar (tanpa `.h`; skala tinggi membuat dialog lebih besar dari layar dan terpotong).
            width: isLandscape ? 1206.h : MediaQuery.sizeOf(context).width,
            height: isLandscape ? 800.h : MediaQuery.sizeOf(context).height,
            child: const _PreviewCapturedPhotoBody(),
          )
        ],
      ),
    );
  }
}

class _PreviewCapturedPhotoBody extends ConsumerWidget {
  const _PreviewCapturedPhotoBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPortrait =
        MediaQuery.orientationOf(context) == Orientation.portrait;

    return MyCard(
      padding: const EdgeInsets.all(30).h,
      child: Flex(
        direction: isPortrait ? Axis.vertical : Axis.horizontal,
        mainAxisSize: MainAxisSize.min,
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: isPortrait
            ? [
                const Expanded(child: _ImageForPortrait()),
                const PreviewDialogRightSide(),
              ]
            : [
                const Expanded(child: PreviewText()),
                const _ImageForLandscape(),
                const Expanded(child: PreviewDialogRightSide()),
              ],
      ),
    );
  }
}

class _ImageForPortrait extends ConsumerWidget {
  const _ImageForPortrait();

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
              height: 785.h,
              cacheHeight: 1600,
              fit: BoxFit.contain,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (frame != null) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (context.mounted) {
                      ref
                          .read(photosCaptureViewmodelProvider.notifier)
                          .onPreviewImageRendered(lastPhotoPath);
                    }
                  });
                }
                return child;
              },
              errorBuilder: (context, error, stackTrace) => Image.asset(
                ImageAssets.placeholder,
                height: 785.h,
                fit: BoxFit.cover,
              ),
            ),
          );
  }
}

class _ImageForLandscape extends ConsumerWidget {
  const _ImageForLandscape();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lastPhotoPath = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.capturedPhotoPaths.lastOrNull?.filePath));

    final provider = getPhotoBytesProvider(lastPhotoPath);

    return AspectRatio(
      aspectRatio: photoAspectRatio,
      child: lastPhotoPath == null
          ? const SizedBox.shrink()
          : AsyncValueWidget(
              value: ref.watch(provider),
              refreshAction: () => ref.invalidate(provider),
              skipLoadingOnRefresh: true,
              data: (data) => Image.memory(
                data!.fileBytes,
                height: 785.h,
                cacheHeight: 1600,
                fit: BoxFit.contain,
                frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                  if (frame != null) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (context.mounted) {
                        ref
                            .read(photosCaptureViewmodelProvider.notifier)
                            .onPreviewImageRendered(lastPhotoPath);
                      }
                    });
                  }
                  return child;
                },
                errorBuilder: (context, error, stackTrace) => Image.asset(
                  ImageAssets.placeholder,
                  height: 785.h,
                  fit: BoxFit.cover,
                ),
              ),
            ),
    );
  }
}
