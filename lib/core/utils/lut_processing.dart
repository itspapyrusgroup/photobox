import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:image/image.dart' as img;

/// Applies a .cube LUT without temporary files, so the same path works on web
/// and native platforms.
List<Uint8List> applyLutToImages(Map<String, Object> parameters) {
  final lutBytes = parameters['lutBytes']! as Uint8List;
  final imageBytes = parameters['imageBytesList']! as List<Uint8List>;
  final maxDimension = parameters['maxDimension'] as int?;
  // 'jpg' = keluaran JPEG (jauh lebih cepat dienkode dan ±8x lebih kecil daripada PNG, cukup untuk foto);
  // bawaan PNG (tanpa kehilangan) dipertahankan untuk pemanggil lain dan tes.
  final jpeg = parameters['format'] == 'jpg';
  final lut = _parseLut(lutBytes);

  return imageBytes
      .map((bytes) =>
          _applyLut(lut, bytes, maxDimension: maxDimension, jpeg: jpeg))
      .toList();
}

class _CubeLut {
  const _CubeLut({required this.size, required this.values});

  final int size;
  final List<int> values;
}

_CubeLut _parseLut(Uint8List bytes) {
  const pngSignature = [137, 80, 78, 71, 13, 10, 26, 10];
  final isPng = bytes.length >= pngSignature.length &&
      Iterable<int>.generate(pngSignature.length)
          .every((i) => bytes[i] == pngSignature[i]);

  if (!isPng) return _parseCubeLut(bytes);

  final image = img.decodePng(bytes);
  if (image == null) throw const FormatException('Invalid PNG LUT atlas.');

  final size = image.height;
  if (size < 2 || image.width != size * size) {
    throw FormatException(
      'Invalid PNG LUT atlas dimensions: ${image.width}x${image.height}.',
    );
  }

  final values = <int>[];
  for (var blue = 0; blue < size; blue++) {
    for (var green = 0; green < size; green++) {
      for (var red = 0; red < size; red++) {
        final pixel = image.getPixel(red + blue * size, green);
        values
          ..add(pixel.r.round().clamp(0, 255))
          ..add(pixel.g.round().clamp(0, 255))
          ..add(pixel.b.round().clamp(0, 255));
      }
    }
  }

  return _CubeLut(size: size, values: values);
}

_CubeLut _parseCubeLut(Uint8List bytes) {
  var size = 0;
  final values = <int>[];

  for (final rawLine in utf8.decode(bytes).split(RegExp(r'\r?\n'))) {
    final line = rawLine.split('#').first.trim();
    if (line.isEmpty ||
        line.startsWith('TITLE') ||
        line.startsWith('DOMAIN_')) {
      continue;
    }

    final parts = line.split(RegExp(r'\s+'));
    if (parts.first == 'LUT_3D_SIZE') {
      size = int.parse(parts[1]);
      continue;
    }
    if (parts.first == 'LUT_1D_SIZE') {
      throw const FormatException('1D .cube LUTs are not supported.');
    }

    if (parts.length == 3) {
      for (final component in parts) {
        values.add((double.parse(component) * 255).round().clamp(0, 255));
      }
    }
  }

  if (size < 2 || values.length != size * size * size * 3) {
    throw const FormatException('Invalid or incomplete 3D .cube LUT.');
  }
  return _CubeLut(size: size, values: values);
}

Uint8List _applyLut(
  _CubeLut lut,
  Uint8List bytes, {
  int? maxDimension,
  bool jpeg = false,
}) {
  final decodeTimer = Stopwatch()..start();
  var image = img.decodeImage(bytes);
  if (image == null) throw const FormatException('Unsupported image data.');
  if (maxDimension != null &&
      (image.width > maxDimension || image.height > maxDimension)) {
    final scale = maxDimension /
        (image.width > image.height ? image.width : image.height);
    image = img.copyResize(
      image,
      width: (image.width * scale).round(),
      height: (image.height * scale).round(),
      interpolation: img.Interpolation.linear,
    );
  }
  decodeTimer.stop();

  final filterTimer = Stopwatch()..start();
  final maximumIndex = lut.size - 1;
  final scale = maximumIndex / 255;
  // Work directly on a packed RGBA buffer instead of allocating Pixel objects
  // for every read and write. This materially reduces filter time on large
  // phone photos while keeping alpha unchanged.
  final rgba = image.getBytes(order: img.ChannelOrder.rgba);
  for (var i = 0; i < rgba.length; i += 4) {
    final red = (rgba[i] * scale).toInt();
    final green = (rgba[i + 1] * scale).toInt();
    final blue = (rgba[i + 2] * scale).toInt();
    final lutIndex = ((blue * lut.size + green) * lut.size + red) * 3;
    rgba[i] = lut.values[lutIndex];
    rgba[i + 1] = lut.values[lutIndex + 1];
    rgba[i + 2] = lut.values[lutIndex + 2];
  }
  filterTimer.stop();

  final filteredImage = img.Image.fromBytes(
    width: image.width,
    height: image.height,
    bytes: rgba.buffer,
    numChannels: 4,
    order: img.ChannelOrder.rgba,
  );
  final encodeTimer = Stopwatch()..start();
  final result = Uint8List.fromList(
    jpeg
        ? img.encodeJpg(filteredImage, quality: 92)
        : img.encodePng(filteredImage),
  );
  encodeTimer.stop();
  debugPrint(
    '[filter] decode+resize ${decodeTimer.elapsedMilliseconds}ms, '
    'lut ${filterTimer.elapsedMilliseconds}ms, '
    'encode ${encodeTimer.elapsedMilliseconds}ms, '
    '${image.width}x${image.height}, ${result.length} bytes',
  );
  return result;
}
