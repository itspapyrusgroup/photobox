import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';

final handleRadius = isAndroidPlatform ? 45.h : 30.h;

/// Callback for when delete icon is tapped
typedef OnDeleteTapped = void Function(int index);

/// CustomPainter for drawing the images and selection indicators
class ImageCanvasPainter extends CustomPainter {
  /// List of image items to draw on the canvas
  final List<CanvasStickerModel> imageItems;

  /// Index of the currently selected image (-1 if none selected)
  final int selectedImageIndex;

  /// Callback when delete icon is tapped
  final OnDeleteTapped? onDeleteTapped;

  /// Creates a new image canvas painter
  ///
  /// [imageItems] is the list of image items to draw
  /// [selectedImageIndex] is the index of the currently selected image
  /// [onDeleteTapped] callback when delete icon is tapped
  ImageCanvasPainter({
    required this.imageItems,
    required this.selectedImageIndex,
    this.onDeleteTapped,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Initialize the paint for drawing images
    final paint = Paint();

    // Draw each image
    for (int i = 0; i < imageItems.length; i++) {
      final item = imageItems[i];

      // Skip if image is not loaded yet
      if (item.image == null) continue;

      final rect = Rect.fromLTWH(
        item.position.dx,
        item.position.dy,
        item.size.width,
        item.size.height,
      );

      // Calculate the center of the image for rotation
      final centerX = item.position.dx + item.size.width / 2;
      final centerY = item.position.dy + item.size.height / 2;
      final center = Offset(centerX, centerY);

      // Save the current canvas state
      canvas.save();

      // Apply rotation transformation
      canvas.translate(center.dx, center.dy);
      canvas.rotate(item.rotation);
      canvas.translate(-center.dx, -center.dy);

      // Draw the image using the actual ui.Image object
      paint.filterQuality = FilterQuality.medium;
      canvas.drawImageRect(
        item.image!,
        Rect.fromLTWH(
          0,
          0,
          item.image!.width.toDouble(),
          item.image!.height.toDouble(),
        ),
        rect,
        paint,
      );

      // Draw selection border and resize handles if this image is selected
      if (i == selectedImageIndex) {
        // Draw delete icon in the center of the image
        final deleteIconPaint = Paint()
          ..color = Colors.red
          ..style = PaintingStyle.fill;

        // Calculate delete icon size as 40% of the minimum dimension
        final minDimension = math.min(item.size.width, item.size.height);
        final deleteIconRadius = minDimension *
            0.4 /
            2; // 40% of min dimension, divided by 2 for radius

        // Draw delete icon background (red circle)
        canvas.drawCircle(center, deleteIconRadius, deleteIconPaint);

        // Draw delete icon (white X)
        final deleteIconLinePaint = Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;

        // Draw X shape with size proportional to the delete icon radius
        // Make X size adapt to the delete icon size - use 60% of the radius for better visibility
        final xOffset = deleteIconRadius * 0.6;
        // Adjust stroke width based on icon size for better visibility
        deleteIconLinePaint.strokeWidth =
            math.max(2.0, deleteIconRadius * 0.15);

        canvas.drawLine(
          Offset(center.dx - xOffset, center.dy - xOffset),
          Offset(center.dx + xOffset, center.dy + xOffset),
          deleteIconLinePaint,
        );
        canvas.drawLine(
          Offset(center.dx + xOffset, center.dy - xOffset),
          Offset(center.dx - xOffset, center.dy + xOffset),
          deleteIconLinePaint,
        );
        // Draw selection border (blue rectangle)
        final borderPaint = Paint()
          ..color = Colors.blue
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;
        canvas.drawRect(rect, borderPaint);

        // Restore canvas state (rotation is already applied)
        canvas.restore();
      } else {
        // Restore canvas state if not selected
        canvas.restore();
      }
    }
  }

  // Check if a point is inside the delete icon
  bool isPointInDeleteIcon(Offset point, int itemIndex) {
    if (itemIndex < 0 || itemIndex >= imageItems.length) return false;

    final item = imageItems[itemIndex];
    final centerX = item.position.dx + item.size.width / 2;
    final centerY = item.position.dy + item.size.height / 2;
    final center = Offset(centerX, centerY);

    // Calculate delete icon size as 40% of the minimum dimension
    final minDimension = math.min(item.size.width, item.size.height);
    final deleteIconRadius =
        minDimension * 0.4 / 2; // 40% of min dimension, divided by 2 for radius

    // Check if the point is within the delete icon's circular area
    return (point.dx - center.dx).abs() < deleteIconRadius &&
        (point.dy - center.dy).abs() < deleteIconRadius;
  }

  /// Selalu menggambar ulang saat layer stiker dibangun ulang. Posisi/ukuran/rotasi stiker diubah LANGSUNG pada
  /// objek di dalam daftar yang sama (setState di StickersLayer), jadi membandingkan `imageItems != imageItems`
  /// tidak pernah mendeteksi perubahan itu: tampilan baru ikut bergerak saat ada pemicu repaint lain, terasa
  /// patah-patah. Layer ini hanya satu CustomPaint dan dibungkus RepaintBoundary, sehingga biayanya kecil.
  @override
  bool shouldRepaint(ImageCanvasPainter oldDelegate) => true;
}
