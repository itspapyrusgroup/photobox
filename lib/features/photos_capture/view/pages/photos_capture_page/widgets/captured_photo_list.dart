import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/captured_photo_card.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/submit_button.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class CapturedPhotoList extends ConsumerStatefulWidget {
  const CapturedPhotoList({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CapturedPhotoListState();
}

class _CapturedPhotoListState extends ConsumerState<CapturedPhotoList> {
  double? aspectRatio;

  @override
  Widget build(BuildContext context) {
    _startListener();

    final (
      isSessionActive,
      isPhotosQuotaReached,
      photosQuota,
    ) = ref.watch(photosCaptureViewmodelProvider.select(
        (v) => (v.isSessionActive, v.isPhotosQuotaReached, v.photosQuota)));
    final capturedPhotos = ref.watch(
        photosCaptureViewmodelProvider.select((v) => v.capturedPhotoPaths));

    final slots = List.generate(
      photosQuota ?? (capturedPhotos.isEmpty ? 1 : capturedPhotos.length),
      (index) {
        final path = capturedPhotos.elementAtOrNull(index)?.filePath;

        return AspectRatio(
          aspectRatio: aspectRatio ?? photoAspectRatio,
          child: CapturedPhotoCard(order: index + 1, imagePath: path),
        );
      },
    );

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          stops: [.0, .3, .6, 1.0],
          colors: [
            Colors.black54,
            Colors.black38,
            Colors.black12,
            Colors.transparent,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(30, 0, 30, 30).h,
        child: Row(
          spacing: 30.h,
          children: [
            Expanded(
              child: HorizontalGalleryView(
                photos: slots,
                crossAxisCount: 1,
                separator: SizedBox(width: 15.h),
              ),
            ),
            if (!isSessionActive || isPhotosQuotaReached) const SubmitButton(),
          ],
        ),
      ),
    );
  }

  void _startListener() {
    return ref.listen(
      photosCaptureViewmodelProvider.select(
        (v) => v.capturedPhotoPaths.firstOrNull,
      ),
      (_, firstCapturedPhoto) async {
        if (firstCapturedPhoto != null) {
          try {
            final image = await ref.read(
                getPhotoBytesProvider(firstCapturedPhoto.filePath).future);
            final size = await getImageDimensions(image!.fileBytes);
            setState(() => aspectRatio = size.width / size.height);
          } catch (e) {
            debugPrint('Failed to get image dimensions: $e');
          }
        }
      },
    );
  }
}
