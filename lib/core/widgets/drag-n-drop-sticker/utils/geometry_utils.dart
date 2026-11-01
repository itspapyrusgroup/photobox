import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';

/// Utility class for geometric calculations related to sticker manipulation
class GeometryUtils {
  /// Calculate the angle between center point and target point
  double getAngle(Offset center, Offset target) {
    // Calculate the angle in radians
    return math.atan2(target.dy - center.dy, target.dx - center.dx);
  }

  /// Rotate a point around the origin by the given angle in radians
  Offset rotatePoint(Offset point, double angle) {
    final cosTheta = math.cos(angle);
    final sinTheta = math.sin(angle);

    return Offset(
      point.dx * cosTheta - point.dy * sinTheta,
      point.dx * sinTheta + point.dy * cosTheta,
    );
  }

  /// Check if a point is inside an image item, accounting for rotation
  bool isPointInsideImage(Offset point, CanvasStickerModel item) {
    // Calculate center of the image for rotation calculations
    final centerX = item.position.dx + item.size.width / 2;
    final centerY = item.position.dy + item.size.height / 2;
    final center = Offset(centerX, centerY);

    // If the image is rotated, transform the point to account for rotation
    if (item.rotation != 0) {
      // Translate point relative to the center of rotation
      final translatedPoint = Offset(
        point.dx - center.dx,
        point.dy - center.dy,
      );

      // Apply inverse rotation to the point
      final cosTheta = math.cos(-item.rotation);
      final sinTheta = math.sin(-item.rotation);
      final rotatedPoint = Offset(
        translatedPoint.dx * cosTheta - translatedPoint.dy * sinTheta,
        translatedPoint.dx * sinTheta + translatedPoint.dy * cosTheta,
      );

      // Translate back to original coordinate system
      final transformedPoint = Offset(
        rotatedPoint.dx + center.dx,
        rotatedPoint.dy + center.dy,
      );

      // Check if the transformed point is inside the unrotated rectangle
      final rect = Rect.fromLTWH(
        item.position.dx,
        item.position.dy,
        item.size.width,
        item.size.height,
      );
      return rect.contains(transformedPoint);
    } else {
      // No rotation, use simple rectangle check
      final rect = Rect.fromLTWH(
        item.position.dx,
        item.position.dy,
        item.size.width,
        item.size.height,
      );
      return rect.contains(point);
    }
  }

  /// Get the resize handle at a given position (if any)
  ResizeHandle? getResizeHandleAtPosition(
      Offset position, CanvasStickerModel item) {
    // Calculate center of the image for rotation calculations
    final centerX = item.position.dx + item.size.width / 2;
    final centerY = item.position.dy + item.size.height / 2;
    final center = Offset(centerX, centerY);

    // If the image is rotated, we need to transform the position to account for rotation
    Offset transformedPosition = position;
    if (item.rotation != 0) {
      // Translate point relative to the center of rotation
      final translatedPoint = Offset(
        position.dx - center.dx,
        position.dy - center.dy,
      );

      // Apply inverse rotation to the point
      final cosTheta = math.cos(-item.rotation);
      final sinTheta = math.sin(-item.rotation);
      final rotatedPoint = Offset(
        translatedPoint.dx * cosTheta - translatedPoint.dy * sinTheta,
        translatedPoint.dx * sinTheta + translatedPoint.dy * cosTheta,
      );

      // Translate back to original coordinate system
      transformedPosition = Offset(
        rotatedPoint.dx + center.dx,
        rotatedPoint.dy + center.dy,
      );
    }

    // Define handle positions in unrotated space
    final topLeft = item.position;
    final topRight = Offset(
      item.position.dx + item.size.width,
      item.position.dy,
    );
    final bottomLeft = Offset(
      item.position.dx,
      item.position.dy + item.size.height,
    );
    final bottomRight = Offset(
      item.position.dx + item.size.width,
      item.position.dy + item.size.height,
    );

    // Calculate rotation handle position (positioned outside the image)
    // Use the maximum of width and height to ensure it's outside the image
    final maxDimension = math.max(item.size.width, item.size.height);
    final rotationHandleDistance =
        maxDimension / 2 + 30; // 30 pixels beyond the edge
    final rotationOffset = Offset(0, -rotationHandleDistance);

    // Apply rotation to the rotation handle position
    final cosTheta = math.cos(item.rotation);
    final sinTheta = math.sin(item.rotation);
    final rotatedOffset = Offset(
      rotationOffset.dx * cosTheta - rotationOffset.dy * sinTheta,
      rotationOffset.dx * sinTheta + rotationOffset.dy * cosTheta,
    );

    final rotationHandle = Offset(
      center.dx + rotatedOffset.dx,
      center.dy + rotatedOffset.dy,
    );

    // Handle hit area size (slightly larger than visual size for easier touch)
    const handleHitAreaSize = 20.0;

    // Check if the point is inside the image
    final isInsideImage = isPointInsideImage(position, item);

    // Check rotation handle first (in rotated space), but only if not inside the image
    if (!isInsideImage &&
        isWithinDistance(position, rotationHandle, handleHitAreaSize)) {
      return ResizeHandle.rotation;
    }

    // Check resize handles (in unrotated space)
    if (isWithinDistance(transformedPosition, topLeft, handleHitAreaSize)) {
      return ResizeHandle.topLeft;
    } else if (isWithinDistance(
      transformedPosition,
      topRight,
      handleHitAreaSize,
    )) {
      return ResizeHandle.topRight;
    } else if (isWithinDistance(
      transformedPosition,
      bottomLeft,
      handleHitAreaSize,
    )) {
      return ResizeHandle.bottomLeft;
    } else if (isWithinDistance(
      transformedPosition,
      bottomRight,
      handleHitAreaSize,
    )) {
      return ResizeHandle.bottomRight;
    }

    return null;
  }

  /// Check if a point is within a certain distance of another point
  bool isWithinDistance(Offset point1, Offset point2, double distance) {
    final dx = point1.dx - point2.dx;
    final dy = point1.dy - point2.dy;
    return dx * dx + dy * dy <= distance * distance;
  }
}
