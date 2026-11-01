import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/canvas_photo.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';

class ImageDragAndDropDestination extends StatelessWidget {
  const ImageDragAndDropDestination({
    super.key,
    this.imageByte,
    this.onImageDropped,
    this.canvasPhotoSettings,
    this.onSettingsUpdated,
  });

  final Uint8List? imageByte;
  final void Function(Uint8List imageByte)? onImageDropped;
  final CanvasPhotoSettingsModel? canvasPhotoSettings;
  final void Function(CanvasPhotoSettingsModel settings)? onSettingsUpdated;

  @override
  Widget build(BuildContext context) {
    final double placeholderHeight = 332.0.h;
    // final double _placeholderWidth = 200.0.h;

    return DragTarget<Uint8List>(
      onWillAcceptWithDetails: (details) => details.data.isNotEmpty,
      onAcceptWithDetails: (data) => onImageDropped?.call(data.data),
      builder: (context, candidateData, rejectedData) {
        if (candidateData.isNotEmpty) {
          return Opacity(
            opacity: .2,
            child: Image.memory(
              candidateData[0]!,
              // cacheWidth: _placeholderWidth.h.toInt(),
              cacheHeight: placeholderHeight.h.toInt(),
              fit: BoxFit.cover,
            ),
          );
        }

        if (rejectedData.isNotEmpty) {
          return Container(
            color: Colors.red.shade300,
            // width: _placeholderWidth,
            height: placeholderHeight,
            child: const Center(
              child: Text(
                'Invalid data',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        }

        if (imageByte == null) {
          return SizedBox(
            // width: _placeholderWidth,
            height: placeholderHeight,
          );
        }

        return CanvasPhoto(
          bytes: imageByte!,
          // cacheWidth: _placeholderWidth.h.toInt(),
          height: placeholderHeight.h,
          settings: canvasPhotoSettings,
          onSettingsUpdated: onSettingsUpdated,
        );
      },
    );
  }
}
