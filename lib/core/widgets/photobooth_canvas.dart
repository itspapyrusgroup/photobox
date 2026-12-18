import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/widgets/stickers_layer.dart';
import 'package:papyrusphotobox/core/widgets/image_drag_and_drop_destination.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/slot_remove_button.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';

class PhotoboothCanvas extends StatelessWidget {
  const PhotoboothCanvas({
    super.key,
    required this.layout,
    this.photos,
    this.selectedPhotoIndex,
    this.showPlaceholder = false,
    this.showBackground = false,
    this.showPhotos = false,
    this.showStickers = false,
    this.backgroundImageByte,
    this.backgroundPosition = BackgroundPosition.front,
    this.stickers,
    this.onPhotoDropped,
    this.onPhotoRemoved,
    this.onPhotoPressed,
    this.onPhotoSettingsUpdated,
    this.onStickersUpdated,
  });

  final LayoutModel layout;
  final Map<int, CanvasPhotoModel>? photos;
  final int? selectedPhotoIndex;
  final bool showPlaceholder;
  final bool showBackground;
  final bool showPhotos;
  final bool showStickers;
  final Uint8List? backgroundImageByte;
  final BackgroundPosition? backgroundPosition;
  final List<CanvasStickerModel>? stickers;
  final void Function(int zIndex, Uint8List imageByte)? onPhotoDropped;

  /// Bila diisi, slot yang berisi foto menampilkan tombol X untuk mengeluarkan fotonya.
  final void Function(int zIndex)? onPhotoRemoved;
  final void Function(int photoIndex, TemplatePhotoModel photo)? onPhotoPressed;
  final void Function(int photoIndex, CanvasPhotoSettingsModel settings)?
      onPhotoSettingsUpdated;
  final void Function(List<CanvasStickerModel> stickers)? onStickersUpdated;

  @override
  Widget build(BuildContext context) {
    final scaleFactor = .9;

    final template = layout.template;
    final image = template.elements.image;
    final sortedPhotos = List<TemplatePhotoModel>.from(template.elements.photo)
      ..sort((a, b) => a.zIndex.compareTo(b.zIndex));

    return ColoredBox(
      color: template.template.backgroundColor.toColor,
      child: SizedBox(
        width: template.template.width * scaleFactor,
        height: template.template.height * scaleFactor,
        child: Stack(
          children: [
            if (showBackground &&
                backgroundImageByte != null &&
                backgroundPosition == BackgroundPosition.back)
              _BackgroundImage(
                image: image,
                backgroundImageByte: backgroundImageByte,
                scaleFactor: scaleFactor,
              ),
            ...sortedPhotos.map(
              (photo) => Positioned(
                top: photo.top * scaleFactor,
                left: photo.left * scaleFactor,
                child: SizedBox(
                  width: photo.width * scaleFactor,
                  height: photo.height * scaleFactor,
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: photo.shadowEnabled
                          ? [
                              BoxShadow(
                                color: photo.shadowColor.toColor,
                                blurRadius: photo.shadowRadius.toDouble(),
                                spreadRadius: photo.shadowDepth.toDouble(),
                              ),
                            ]
                          : null,
                      color: showPlaceholder
                          ? const Color(0xFFD1D5DB)
                          : Colors.transparent,
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // if (showPlaceholderText)
                        //   Center(
                        //     child: LayoutBuilder(
                        //       builder: (ctx, constraints) {
                        //         final fontSize = constraints.maxHeight * 0.4;
                        //         return Text(
                        //           '${photo.photoNumber}',
                        //           style: TextStyle(
                        //             color: Colors.white,
                        //             fontSize: fontSize,
                        //             fontWeight: FontWeight.w500,
                        //             height: 1,
                        //           ),
                        //         );
                        //       },
                        //     ),
                        //   ),
                        Pressable(
                          onTap: photos?[photo.zIndex]?.imageByte == null ||
                                  onPhotoPressed == null
                              ? null
                              : () => onPhotoPressed?.call(photo.zIndex, photo),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              border: selectedPhotoIndex == photo.zIndex
                                  ? Border.all(
                                      color: MyColors.lightWisteria,
                                      width: 8,
                                      strokeAlign:
                                          BorderSide.strokeAlignOutside,
                                    )
                                  : null,
                            ),
                            child: ImageDragAndDropDestination(
                              imageByte: showPhotos
                                  ? (photos?[photo.zIndex]?.imageByte)
                                  : null,
                              onImageDropped: (imageByte) =>
                                  onPhotoDropped?.call(photo.zIndex, imageByte),
                              canvasPhotoSettings:
                                  photos?[photo.zIndex]?.settings,
                              onSettingsUpdated: (settings) =>
                                  onPhotoSettingsUpdated?.call(
                                      photo.zIndex, settings),
                            ),
                          ),
                        ),
                        if (onPhotoRemoved != null &&
                            showPhotos &&
                            photos?[photo.zIndex]?.imageByte != null)
                          SlotRemoveButton(
                            slotWidth: photo.width * scaleFactor,
                            slotHeight: photo.height * scaleFactor,
                            onPressed: () => onPhotoRemoved!(photo.zIndex),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (showBackground &&
                backgroundImageByte != null &&
                backgroundPosition == BackgroundPosition.front)
              _BackgroundImage(
                image: image,
                backgroundImageByte: backgroundImageByte,
                scaleFactor: scaleFactor,
              ),
            if (showStickers)
              Positioned.fill(
                // Layer sendiri: menggeser stiker hanya menggambar ulang lapisan stiker, bukan foto dan latar
                // beresolusi besar di bawahnya (itu yang membuat geser stiker berat di tablet).
                child: RepaintBoundary(
                  child: StickersLayer(
                  key: ValueKey(stickers?.length),
                  width: template.template.height * scaleFactor,
                  height: template.template.height * scaleFactor,
                  initialStickers: stickers,
                  // onStickerSelected: (index, sticker) =>
                  //     print('Selected sticker: $index'),
                  // onStickerMoved: (index, position) =>
                  //     print('Moved sticker: $index, $position'),
                  // onStickerResized: (index, size) =>
                  //     _onStickerResized(ref, index, size),
                  // onStickerRotated: (index, rotation) =>
                  //     _onStickerRotated(ref, index, rotation),
                  // onStickerAdded: (index, sticker) =>
                  //     print('Added sticker at ${sticker.position}'),
                  onStickersUpdated: onStickersUpdated,
                  // onStickerDeleted: (index) =>
                  //     _onStickerDeleted(ref, index),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _BackgroundImage extends StatelessWidget {
  const _BackgroundImage({
    required this.image,
    required this.backgroundImageByte,
    this.scaleFactor = 1,
  });

  final TemplateImageModel image;
  final Uint8List? backgroundImageByte;
  final double scaleFactor;

  @override
  Widget build(BuildContext context) {
    if (backgroundImageByte == null) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      child: IgnorePointer(
        child: Image.memory(
          backgroundImageByte!,
          width: image.width * scaleFactor,
          height: image.height * scaleFactor,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
