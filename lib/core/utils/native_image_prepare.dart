import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:papyrusphotobox/core/utils/lut_processing.dart';

/// Menyiapkan foto kerja memakai codec gambar native Flutter (decode + perkecil sekaligus oleh
/// engine), bukan decoder/encoder pure-Dart yang sangat lambat untuk foto kamera 12MP di tablet.
/// Mengembalikan null bila gagal (pemanggil fallback ke jalur pure-Dart di isolate).
Future<PreparedPhoto?> preparePhotoWithEngine(
  Uint8List bytes, {
  required int maxDimension,
}) async {
  final stopwatch = Stopwatch()..start();
  ui.ImmutableBuffer? buffer;
  ui.ImageDescriptor? descriptor;
  try {
    buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
    descriptor = await ui.ImageDescriptor.encoded(buffer);

    final sourceWidth = descriptor.width;
    final sourceHeight = descriptor.height;
    if (sourceWidth <= 0 || sourceHeight <= 0) return null;

    int? targetWidth;
    int? targetHeight;
    if (sourceWidth > maxDimension || sourceHeight > maxDimension) {
      final scale =
          maxDimension / (sourceWidth > sourceHeight ? sourceWidth : sourceHeight);
      targetWidth = (sourceWidth * scale).round().clamp(1, sourceWidth).toInt();
      targetHeight =
          (sourceHeight * scale).round().clamp(1, sourceHeight).toInt();
    }

    final codec = await descriptor.instantiateCodec(
      targetWidth: targetWidth,
      targetHeight: targetHeight,
    );
    try {
      final frame = await codec.getNextFrame();
      final image = frame.image;
      try {
        final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
        if (data == null) return null;
        final rgba = Uint8List.fromList(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        );
        stopwatch.stop();
        debugPrint(
          '[filter] engine prepare ${stopwatch.elapsedMilliseconds}ms, '
          '${image.width}x${image.height}',
        );
        return PreparedPhoto(
          width: image.width,
          height: image.height,
          rgba: rgba,
        );
      } finally {
        image.dispose();
      }
    } finally {
      codec.dispose();
    }
  } catch (error) {
    debugPrint('[filter] engine prepare gagal: $error');
    return null;
  } finally {
    descriptor?.dispose();
    buffer?.dispose();
  }
}
