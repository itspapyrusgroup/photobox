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
    this.enablePhotoSwitch = false,
    this.onPhotoSwapped,
    this.onEmptyTap,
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

  /// Bila true, foto di slot dapat ditarik (tekan lama) lalu dilepas ke slot lain untuk
  /// menukar posisi foto antar slot.
  final bool enablePhotoSwitch;
  final void Function(int fromPhotoIndex, int toPhotoIndex)? onPhotoSwapped;

  /// Tap di area kanvas kosong (bukan slot foto), mis. untuk melepas pilihan foto.
  final VoidCallback? onEmptyTap;

  @override
  Widget build(BuildContext context) {
    final scaleFactor = .9;

    final template = layout.template;
    final image = template.elements.image;
    final sortedPhotos = List<TemplatePhotoModel>.from(template.elements.photo)
      ..sort((a, b) => a.zIndex.compareTo(b.zIndex));

    return GestureDetector(
      onTap: onEmptyTap,
      child: ColoredBox(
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
                        _PhotoSlotContent(
                          photo: photo,
                          photoBytes: showPhotos
                              ? (photos?[photo.zIndex]?.imageByte)
                              : null,
                          settings: photos?[photo.zIndex]?.settings,
                          selectedPhotoIndex: selectedPhotoIndex,
                          onPhotoDropped: onPhotoDropped,
                          onPhotoPressed: onPhotoPressed,
                          onPhotoSettingsUpdated: onPhotoSettingsUpdated,
                          enablePhotoSwitch: enablePhotoSwitch,
                          onPhotoSwapped: onPhotoSwapped,
                          slotWidth: photo.width * scaleFactor,
                          slotHeight: photo.height * scaleFactor,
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
    ),
    );
  }
}

class _PhotoSlotContent extends StatelessWidget {
  const _PhotoSlotContent({
    required this.photo,
    required this.photoBytes,
    required this.settings,
    required this.selectedPhotoIndex,
    required this.onPhotoDropped,
    required this.onPhotoPressed,
    required this.onPhotoSettingsUpdated,
    required this.enablePhotoSwitch,
    required this.onPhotoSwapped,
    required this.slotWidth,
    required this.slotHeight,
  });

  final TemplatePhotoModel photo;
  final Uint8List? photoBytes;
  final CanvasPhotoSettingsModel? settings;
  final int? selectedPhotoIndex;
  final void Function(int zIndex, Uint8List imageByte)? onPhotoDropped;
  final void Function(int photoIndex, TemplatePhotoModel photo)? onPhotoPressed;
  final void Function(int photoIndex, CanvasPhotoSettingsModel settings)?
      onPhotoSettingsUpdated;
  final bool enablePhotoSwitch;
  final void Function(int fromPhotoIndex, int toPhotoIndex)? onPhotoSwapped;
  final double slotWidth;
  final double slotHeight;

  @override
  Widget build(BuildContext context) {
    final switchEnabled = enablePhotoSwitch && onPhotoSwapped != null;
    final bytes = photoBytes;
    // Hanya foto terpilih (mode atur) yang menerima gesture geser/cubit/putar; foto lain tetap
    // bisa ditarik untuk tukar posisi.
    final editable = onPhotoSettingsUpdated != null &&
        selectedPhotoIndex == photo.zIndex;

    Widget buildBaseSlot({required bool wrapLegacyDropTarget}) => Pressable(
          onTap: bytes == null || onPhotoPressed == null
              ? null
              : () => onPhotoPressed!(photo.zIndex, photo),
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: selectedPhotoIndex == photo.zIndex
                  ? Border.all(
                      color: MyColors.lightWisteria,
                      width: 8,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    )
                  : null,
            ),
            child: ImageDragAndDropDestination(
              imageByte: bytes,
              acceptDrops: wrapLegacyDropTarget,
              onImageDropped: (imageByte) =>
                  onPhotoDropped?.call(photo.zIndex, imageByte),
              canvasPhotoSettings: settings,
              onSettingsUpdated: editable
                  ? (settings) =>
                      onPhotoSettingsUpdated!.call(photo.zIndex, settings)
                  : null,
            ),
          ),
        );

    // Alur lama (galeri foto di halaman layout): target drop Uint8List standar.
    if (!switchEnabled) return buildBaseSlot(wrapLegacyDropTarget: true);

    final animatedSlot = bytes == null
        ? buildBaseSlot(wrapLegacyDropTarget: false)
        : AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            layoutBuilder: (currentChild, previousChildren) => Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            ),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.9, end: 1.0).animate(animation),
                child: child,
              ),
            ),
            child: KeyedSubtree(
              key: ValueKey(bytes),
              child: buildBaseSlot(wrapLegacyDropTarget: false),
            ),
          );

    // Satu DragTarget<Object> untuk semua payload slot: int (tukar/mindah foto antar slot) atau
    // Uint8List (drop foto dari galeri). Menghindari DragTarget bertipe beda bersarang yang
    // saling melempar cast error / memicu rebuild berulang saat drop.
    return DragTarget<Object>(
      onWillAcceptWithDetails: (details) {
        final data = details.data;
        if (data is int) return data != photo.zIndex;
        if (data is Uint8List) return onPhotoDropped != null;
        return false;
      },
      onAcceptWithDetails: (details) {
        final data = details.data;
        if (data is int) {
          onPhotoSwapped!(data, photo.zIndex);
        } else if (data is Uint8List) {
          onPhotoDropped?.call(photo.zIndex, data);
        }
      },
      builder: (context, candidateData, rejectedData) {
        final highlighted = candidateData.isNotEmpty;
        Widget slot = animatedSlot;
        if (bytes != null && !editable) {
          // Feedback drag kecil (±120 px sisi terpanjang) agar slot tujuan tetap terlihat.
          final maxSide = slotWidth > slotHeight ? slotWidth : slotHeight;
          final feedbackScale = maxSide > 120 ? 120 / maxSide : 1.0;
          final feedbackWidth = slotWidth * feedbackScale;
          final feedbackHeight = slotHeight * feedbackScale;
          slot = Draggable<int>(
            data: photo.zIndex,
            maxSimultaneousDrags: 1,
            dragAnchorStrategy: (draggable, context, position) =>
                Offset(feedbackWidth / 2, feedbackHeight / 2),
            feedback: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.85, end: 1.0),
              duration: const Duration(milliseconds: 140),
              curve: Curves.easeOut,
              builder: (context, scale, child) =>
                  Transform.scale(scale: scale, child: child),
              child: SizedBox(
                width: feedbackWidth,
                height: feedbackHeight,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Opacity(
                    opacity: .92,
                    child: Image.memory(bytes, fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
            childWhenDragging: Opacity(
              opacity: .35,
              child: buildBaseSlot(wrapLegacyDropTarget: false),
            ),
            child: animatedSlot,
          );
        }
        if (!highlighted) return slot;
        return Stack(
          fit: StackFit.expand,
          children: [
            slot,
            IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: MyColors.lightWisteria,
                    width: 8,
                  ),
                ),
              ),
            ),
          ],
        );
      },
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
