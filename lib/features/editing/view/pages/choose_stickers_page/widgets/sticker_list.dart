import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class StickerList extends ConsumerWidget {
  const StickerList({super.key});

  void _onStickerTap(WidgetRef ref, Uint8List imageBytes) {
    final selectedCanvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    final currentStickers = ref.read(editingViewmodelProvider
        .select((v) => v.canvases[selectedCanvasIndex].stickers));

    // Create a new sticker at 100,100
    final newSticker = CanvasStickerModel(
      id: math.Random().nextInt(1000).toString(),
      imageBytes: imageBytes,
      position: const Offset(100, 100),
      size: const Size(200, 200),
      rotation: 0.0,
    );

    // Add the new sticker to the current list
    final updatedStickers = [...currentStickers, newSticker];

    // Update the canvas stickers
    ref
        .read(editingViewmodelProvider.notifier)
        .setCanvasStickers(selectedCanvasIndex, updatedStickers);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedStickerCategoryId = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedStickerCategoryId));

    final provider = getStickersProvider(selectedStickerCategoryId);

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      data: (data) {
        if (data.isEmpty) {
          return const ErrorMessage(message: 'Data is unavailable.');
        }

        return RefreshIndicator(
          onRefresh: () => ref.refresh(provider.future),
          child: HorizontalGalleryView(
            clipBehavior: Clip.none,
            separator: SizedBox.square(dimension: 15.h),
            photos: data
                .map((e) => StickerCard(
                      imagePath: e.imageUrl,
                      onTap: (imageBytes) => _onStickerTap(ref, imageBytes),
                    ))
                .toList(),
          ),
        );
      },
    );
  }
}
