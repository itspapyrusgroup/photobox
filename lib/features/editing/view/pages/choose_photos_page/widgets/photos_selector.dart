import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_photos_page/widgets/photo.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class PhotosSelector extends ConsumerWidget {
  const PhotosSelector({super.key});

  void _selectPhotoByIndex(WidgetRef ref, int index) {
    final selectLimit = ref.read(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.serviceSettings.selectLimit));
    final selectedPhotosCount = ref.read(
        editingViewmodelProvider.select((v) => v.selectedPhotoIndexes.length));

    final canSelectMorePhoto = selectedPhotosCount < selectLimit;
    if (!canSelectMorePhoto) return;

    ref.read(editingViewmodelProvider.notifier).addSelectedPhotoIndex(index);
  }

  void _unselectPhotoByIndex(WidgetRef ref, int index) {
    ref.read(editingViewmodelProvider.notifier).removeSelectedPhotoIndex(index);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final capturedPhotos =
        ref.watch(editingViewmodelProvider.select((v) => v.capturedPhotos));
    final selectedPhotoIndexes = ref
        .watch(editingViewmodelProvider.select((v) => v.selectedPhotoIndexes));
    final canSelect = ref.watch(photoboothWorkflowViewmodelProvider.select(
        (v) =>
            selectedPhotoIndexes.length <
            v.transaction.serviceSettings.selectLimit));

    final slots = List.generate(
      capturedPhotos.length,
      (index) {
        final photo = capturedPhotos.elementAtOrNull(index);

        if (photo == null) return SizedBox.fromSize();

        final isSelected = selectedPhotoIndexes.contains(index);
        final order = selectedPhotoIndexes.contains(index)
            ? selectedPhotoIndexes.indexOf(index) + 1
            : null;

        return Pressable(
          onTap: () => isSelected
              ? _unselectPhotoByIndex(ref, index)
              : canSelect
                  ? _selectPhotoByIndex(ref, index)
                  : null,
          child: Photo(
            photoBytes: capturedPhotos[index].fileBytes,
            isSelected: isSelected,
            order: order,
            semiTransparent: !canSelect && !isSelected,
          ),
        );
      },
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30).h,
      child: HorizontalGalleryView(
        photos: slots,
        crossAxisCount: 2,
        separator: SizedBox(width: 15.h, height: 8.h),
      ),
    );
  }
}
