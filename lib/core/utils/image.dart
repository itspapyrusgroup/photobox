import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Converts a base64-encoded image string to bytes.
///
/// Args:
///   [base64Image]: The base64-encoded image string, optionally with data URI prefix.
///
/// Returns:
///   A [Uint8List] containing the decoded image bytes, or null if conversion fails.
Uint8List? convertBase64ImageToBytes(String? base64Image) {
  // Check if input is null or empty
  if (base64Image == null || base64Image.isEmpty) return null;

  try {
    // Handle both with and without data URI prefix cases
    final String cleanBase64;
    if (base64Image.contains(',')) {
      final parts = base64Image.split(',');
      if (parts.length != 2) {
        debugPrint(
            '[convertBase64ImageToBytes()] Invalid base64 format - wrong number of parts');
        return null;
      }
      cleanBase64 = parts[1];
    } else {
      cleanBase64 = base64Image;
    }

    // Remove any whitespace that might be in the base64 string
    final String trimmedBase64 = cleanBase64.replaceAll(RegExp(r'\s'), '');

    // Validate base64 string format - standard base64 or base64url
    if (trimmedBase64.contains(RegExp(r'[^A-Za-z0-9+/=\-_]'))) {
      debugPrint(
          '[convertBase64ImageToBytes()] Invalid base64 characters detected');
      return null;
    }

    final bytes = base64Decode(cleanBase64);
    if (bytes.isEmpty) {
      debugPrint('[convertBase64ImageToBytes()] Decoded bytes are empty');
      return null;
    }

    return Uint8List.fromList(bytes);
  } catch (e) {
    debugPrint(
        '[convertBase64ImageToBytes()] Error converting base64 image to bytes: $e');
    return null;
  }
}

/// Resizes an image represented by [imageBytes] ONLY if its dimensions are LARGER
/// than the specified [maxDimension] (downscaling), always maintaining
/// the original aspect ratio.
///
/// - If [maxDimension] is null, the original [imageBytes] is returned.
/// - If the original image is already smaller than or equal to the specified target dimension
///   (i.e., both width and height <= maxDimension),
///   the original [imageBytes] is returned without modification.
/// - If downscaling is needed:
///   - The image is scaled down proportionally (maintaining aspect ratio).
///   - The image is scaled down until the larger dimension (width or height) equals [maxDimension].
///   - This ensures the final image fits within the [maxDimension] bound for both width and height,
///     while preserving the aspect ratio.
/// - The resized image is encoded as JPG.
/// - Uses [img.Interpolation.average], often suitable for downscaling.
///
/// Throws [ArgumentError] if [imageBytes] cannot be decoded.
/// Returns the original or resized image bytes as a [Future<Uint8List>].
Future<Uint8List> scaleDownImage(
  Uint8List imageBytes,
  int? maxDimension,
) async {
  if (maxDimension == null) return imageBytes;

  // Decode and resize off the UI isolate so capture previews stay responsive.
  return compute(_scaleDownImage, {
    'imageBytes': imageBytes,
    'maxDimension': maxDimension,
  });
}

Uint8List _scaleDownImage(Map<String, Object> arguments) {
  final imageBytes = arguments['imageBytes']! as Uint8List;
  final maxDimension = arguments['maxDimension']! as int;
  final originalImage = img.decodeImage(imageBytes);
  if (originalImage == null) {
    throw ArgumentError(
      'Could not decode image bytes. Input might be corrupted or unsupported.',
    );
  }

  final largerDimension = max(originalImage.width, originalImage.height);
  if (largerDimension <= maxDimension) return imageBytes;

  final scale = maxDimension / largerDimension;
  final resizedImage = img.copyResize(
    originalImage,
    width: max(1, (originalImage.width * scale).round()),
    height: max(1, (originalImage.height * scale).round()),
    interpolation: img.Interpolation.average,
  );
  return Uint8List.fromList(img.encodeJpg(resizedImage));
}

/// Rotates an image represented by [imageBytes].
///
/// Args:
///   [imageBytes]: The raw byte data of the image (Uint8List).
///   [degrees]: The rotation angle. Must be one of 0, 90, 180, 270.
///
/// Returns:
///   A [Future<Uint8List?>] containing the rotated image bytes in PNG format.
///   Returns `null` if the input bytes are not a valid image, if the degrees
///   are invalid, or if any error occurs during processing.
///   Returns the original [imageBytes] directly if [degrees] is 0.
///
/// Note:
///   This function performs decoding, rotation, and encoding, which can be
///   CPU-intensive. It uses [compute] to run this work in a separate isolate,
///   preventing UI freezes. The output image is always encoded as PNG.
Future<Uint8List?> rotateImage(Uint8List imageBytes, int degrees) async {
  // --- Input Validation ---
  if (imageBytes.isEmpty) {
    debugPrint('Error: Input imageBytes is empty.');
    return null;
  }
  if (![0, 90, 180, 270].contains(degrees)) {
    debugPrint('Error: Invalid rotation degrees. Must be 0, 90, 180, or 270.');
    return null;
  }

  // --- Optimization: No rotation needed ---
  if (degrees == 0) {
    return imageBytes;
  }

  // --- Perform rotation in a separate isolate ---
  try {
    // Pass data to the isolate function via a Map
    final Map<String, dynamic> isolateData = {
      'bytes': imageBytes,
      'degrees': degrees,
    };
    // compute function requires a top-level or static function
    return await compute(_rotateIsolate, isolateData);
  } catch (e) {
    debugPrint('Error during image rotation using compute: $e');
    return null;
  }
}

// --- Isolate Function ---
// This function runs in a separate isolate.
// It must be a top-level function or a static method.
Uint8List? _rotateIsolate(Map<String, dynamic> data) {
  final Uint8List bytes = data['bytes'] as Uint8List;
  final int degrees = data['degrees'] as int;

  try {
    // 1. Decode the image
    // decodeImage tries to determine the format automatically (PNG, JPG, GIF, etc.)
    final img.Image? decodedImage = img.decodeImage(bytes);

    if (decodedImage == null) {
      // Failed to decode - invalid image data
      debugPrint('Isolate Error: Failed to decode image bytes.');
      return null;
    }

    // 2. Rotate the image
    // copyRotate creates a rotated copy.
    final img.Image rotatedImage = img.copyRotate(decodedImage,
        angle: degrees.toDouble()); // Note: angle is double

    // 3. Re-encode the image (using PNG for broad compatibility and lossless rotation)
    // You could potentially try to detect the original format and encode
    // back to that, but decodeImage doesn't easily expose the original format.
    // PNG is a safe default.
    final Uint8List rotatedBytes = img.encodePng(rotatedImage);

    return rotatedBytes;
  } catch (e) {
    // Catch potential errors during decode/rotate/encode
    debugPrint('Isolate Error during image processing: $e');
    return null;
  }
}
