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
Future<Uint8List?> rotateImage(
  Uint8List imageBytes,
  int degrees, {
  int? jpegQuality,
}) async {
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
      'jpegQuality': jpegQuality,
    };
    // compute function requires a top-level or static function
    return await compute(_rotateIsolate, isolateData);
  } catch (e) {
    debugPrint('Error during image rotation using compute: $e');
    return null;
  }
}

/// Applies the configured quarter-turn rotation and ensures the saved image
/// has portrait dimensions. Some cameras return a portrait frame even when
/// the configured rotation is 90 or 270 degrees, so blindly rotating those
/// bytes would turn the result back into landscape.
Future<Uint8List?> rotateImageToPortrait(
  Uint8List imageBytes,
  int degrees, {
  String? sourceExtension,
}) async {
  if (imageBytes.isEmpty || !const [90, 270].contains(degrees)) return null;
  final dimensions = _readEncodedImageDimensions(imageBytes);
  if (dimensions != null && dimensions[0] <= dimensions[1]) return imageBytes;

  try {
    return await compute(_rotateToPortraitIsolate, {
      'bytes': imageBytes,
      'degrees': degrees,
      'sourceExtension': sourceExtension?.toLowerCase(),
    });
  } catch (error) {
    debugPrint('Error ensuring portrait camera image: $error');
    return null;
  }
}

/// Reads dimensions from PNG and JPEG headers without decoding the full image.
List<int>? _readEncodedImageDimensions(Uint8List bytes) {
  if (bytes.length >= 24 &&
      bytes[0] == 0x89 &&
      bytes[1] == 0x50 &&
      bytes[2] == 0x4e &&
      bytes[3] == 0x47) {
    int readUint32(int offset) =>
        (bytes[offset] << 24) |
        (bytes[offset + 1] << 16) |
        (bytes[offset + 2] << 8) |
        bytes[offset + 3];
    return [readUint32(16), readUint32(20)];
  }

  if (bytes.length < 4 || bytes[0] != 0xff || bytes[1] != 0xd8) return null;
  const frameHeaders = {
    0xc0,
    0xc1,
    0xc2,
    0xc3,
    0xc5,
    0xc6,
    0xc7,
    0xc9,
    0xca,
    0xcb,
    0xcd,
    0xce,
    0xcf,
  };
  var offset = 2;
  while (offset + 3 < bytes.length) {
    if (bytes[offset] != 0xff) return null;
    while (offset < bytes.length && bytes[offset] == 0xff) {
      offset++;
    }
    if (offset >= bytes.length) return null;
    final marker = bytes[offset++];
    if (marker == 0xda || marker == 0xd9) return null;
    if (marker == 0x01 || (marker >= 0xd0 && marker <= 0xd7)) continue;
    if (offset + 1 >= bytes.length) return null;

    final segmentLength = (bytes[offset] << 8) | bytes[offset + 1];
    if (segmentLength < 2 || offset + segmentLength > bytes.length) return null;
    if (frameHeaders.contains(marker) && segmentLength >= 7) {
      final height = (bytes[offset + 3] << 8) | bytes[offset + 4];
      final width = (bytes[offset + 5] << 8) | bytes[offset + 6];
      return [width, height];
    }
    offset += segmentLength;
  }
  return null;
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
    // Default PNG (lossless). Live view meminta JPEG ([jpegQuality]) karena jauh lebih cepat dan kecil.
    final jpegQuality = data['jpegQuality'] as int?;
    final Uint8List rotatedBytes = jpegQuality == null
        ? img.encodePng(rotatedImage)
        : img.encodeJpg(rotatedImage, quality: jpegQuality);

    return rotatedBytes;
  } catch (e) {
    // Catch potential errors during decode/rotate/encode
    debugPrint('Isolate Error during image processing: $e');
    return null;
  }
}

/// Memperkecil foto untuk diunggah bila ukurannya melebihi [maxBytes] (mis. PNG hasil rotasi yang bisa
/// puluhan MB): sisi terpanjang dibatasi [maxDimension] lalu dikodekan JPEG kualitas 88. Foto yang sudah
/// kecil dikembalikan apa adanya; bila gagal diproses, foto asli dikembalikan. Dikerjakan di isolate lain
/// agar UI tidak membeku.
Future<Uint8List> shrinkImageForUpload(
  Uint8List bytes, {
  int maxBytes = 12 * 1024 * 1024,
  int maxDimension = 5000,
}) async {
  if (bytes.length <= maxBytes) return bytes;
  try {
    final out = await compute(_shrinkImageSync, <Object>[bytes, maxDimension]);
    debugPrint(
        '[shrinkImageForUpload] ${bytes.length} -> ${out.length} byte');
    return out.length < bytes.length ? out : bytes;
  } catch (e) {
    debugPrint('[shrinkImageForUpload] gagal, memakai foto asli: $e');
    return bytes;
  }
}

Uint8List _shrinkImageSync(List<Object> args) {
  final bytes = args[0] as Uint8List;
  final maxDimension = args[1] as int;
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return bytes;
  var image = decoded;
  final longer = max(image.width, image.height);
  if (longer > maxDimension) {
    final scale = maxDimension / longer;
    image = img.copyResize(
      image,
      width: max(1, (image.width * scale).round()),
      height: max(1, (image.height * scale).round()),
      interpolation: img.Interpolation.average,
    );
  }
  return Uint8List.fromList(img.encodeJpg(image, quality: 88));
}

Uint8List? _rotateToPortraitIsolate(Map<String, dynamic> data) {
  final Uint8List bytes = data['bytes'] as Uint8List;
  final int degrees = data['degrees'] as int;
  final String? sourceExtension = data['sourceExtension'] as String?;
  try {
    final decodedImage = img.decodeImage(bytes);
    if (decodedImage == null) return null;

    if (decodedImage.width <= decodedImage.height) return bytes;

    final portraitImage =
        img.copyRotate(decodedImage, angle: degrees.toDouble());
    if (sourceExtension == 'jpg' || sourceExtension == 'jpeg') {
      return Uint8List.fromList(img.encodeJpg(portraitImage, quality: 95));
    }
    return Uint8List.fromList(img.encodePng(portraitImage));
  } catch (error) {
    debugPrint('Isolate error ensuring portrait image: $error');
    return null;
  }
}
