import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/photobooth_canvas.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class CanvasListCapturer extends ConsumerWidget {
  const CanvasListCapturer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCapturing =
        ref.watch(canvasUploadAndSubmissionViewmodelProvider).isLoading;
    final canvases =
        ref.watch(editingViewmodelProvider.select((v) => v.canvases));

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: isCapturing ? const NeverScrollableScrollPhysics() : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 30.h,
        children: canvases
            .map(
              (canvas) => RepaintBoundary(
                key: ref.read(getGlobalKeyProvider(canvas.id)),
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: ColoredBox(
                    color: MyColors.white,
                    child: IgnorePointer(
                      ignoring: true,
                      child: PhotoboothCanvas(
                        layout: canvas.layout,
                        photos: canvas.photos,
                        backgroundImageByte: canvas.background?.imageByte,
                        backgroundPosition: canvas
                            .background?.layoutBackground.backgroundPosition,
                        stickers: canvas.stickers,
                        showBackground: true,
                        showPlaceholder: false,
                        showPhotos: true,
                        showStickers: true,
                      ),
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
