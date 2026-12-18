import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/photo_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Memasang [imageBytes] ke slot kosong berikutnya pada kanvas terpilih. False bila semua slot sudah terisi.
bool placePhotoInNextEmptyFrame(WidgetRef ref, Uint8List imageBytes) {
  final editingState = ref.read(editingViewmodelProvider);
  final canvasIndex = editingState.ui.selectedCanvasIndex;
  if (canvasIndex < 0 || canvasIndex >= editingState.canvases.length) {
    return false;
  }

  final canvas = editingState.canvases[canvasIndex];
  final frames = [...canvas.layout.template.elements.photo]
    ..sort((a, b) => a.photoNumber.compareTo(b.photoNumber));

  for (final frame in frames) {
    if (canvas.photos.containsKey(frame.zIndex)) continue;

    ref.read(editingViewmodelProvider.notifier).setCanvasPhoto(
          canvasIndex,
          CanvasPhotoModel(
            id: frame.zIndex,
            imageByte: imageBytes,
            settings: const CanvasPhotoSettingsModel(),
          ),
        );
    return true;
  }

  return false;
}

class PhotoList extends ConsumerWidget {
  const PhotoList({super.key});

  bool _placePhotoInNextEmptyFrame(WidgetRef ref, Uint8List imageBytes) =>
      placePhotoInNextEmptyFrame(ref, imageBytes);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(editingViewmodelProvider
        .select((v) => v.filteredSelectedPhotos ?? v.selectedPhotos));
    // Byte foto yang sudah ditempatkan di layout mana pun (objek yang sama dengan daftar galeri).
    final placedBytes = ref.watch(editingViewmodelProvider.select((v) => [
          for (final canvas in v.canvases)
            for (final p in canvas.photos.values) p.imageByte,
        ]));

    return MyCard(
      padding: const EdgeInsets.symmetric(vertical: 30).h,
      child: Column(
        spacing: 24.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30).h,
            child: Row(
              children: [
                Text(
                  'Fotomu',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.h,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 15.h),
                Icon(
                  Icons.touch_app,
                  color: MyColors.jumbo,
                  size: 24.h,
                ),
                SizedBox(width: 5.h),
                Expanded(
                  child: Text(
                    'sentuh foto untuk memasang, atau tekan lama lalu tarik; tekan X di kanvas untuk melepas',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: MyColors.jumbo,
                      fontSize: 24.h,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30).h,
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 15.h,
                children: photos
                    .map(
                      (photo) => PhotoCard(
                        imageBytes: photo.fileBytes,
                        isUsed: placedBytes
                            .any((b) => identical(b, photo.fileBytes)),
                        onTap: () {
                          final placed =
                              _placePhotoInNextEmptyFrame(ref, photo.fileBytes);
                          if (!placed) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Semua slot sudah terisi.'),
                              ),
                            );
                          }
                        },
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
