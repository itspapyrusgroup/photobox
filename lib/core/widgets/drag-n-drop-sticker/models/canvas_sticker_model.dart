import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Class to store image data for stickers
class CanvasStickerModel {
  final String id;

  /// Image bytes data (required for image)
  final Uint8List imageBytes;

  /// The loaded image object
  ui.Image? image;

  /// Position of the image on the canvas
  Offset position;

  /// Size of the image on the canvas
  Size size;

  /// Rotation in radians
  double rotation;

  /// Creates a new image item for the sticker editor
  ///
  /// [imageBytes] is the image data as Uint8List
  /// [position] is the initial position on the canvas
  /// [size] is the initial size of the image
  /// [image] is the optional pre-loaded image
  /// [rotation] is the initial rotation in radians (defaults to 0)
  CanvasStickerModel({
    required this.id,
    required this.imageBytes,
    required this.position,
    required this.size,
    this.image,
    this.rotation = 0.0,
  });

  @override
  String toString() {
    return 'ImageItem(id: $id, imageBytes: $imageBytes, position: $position, size: $size, image: $image, rotation: $rotation)';
  }
}

/// Enum to identify which resize handle is being manipulated
enum ResizeHandle {
  /// Top left corner resize handle
  topLeft,

  /// Top right corner resize handle
  topRight,

  /// Bottom left corner resize handle
  bottomLeft,

  /// Bottom right corner resize handle
  bottomRight,

  /// Rotation handle
  rotation,
}
