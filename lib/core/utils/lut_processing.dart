import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:image/image.dart' as img;

/// Batas sisi terpanjang foto kerja pemfilteran. Hasil filter dipakai ulang sebagai foto di kanvas,
/// jadi resolusinya sama dengan perilaku lama (1400 px) agar hasil cetak tidak menurun.
const int kFilterWorkingDimension = 1400;

/// LUT 3D siap pakai: nilai RGB 0-255 hasil penguraian berkas .cube teks atau atlas PNG. Diurai sekali
/// per filter lalu disimpan pemanggil dan dikirim ke isolate sebagai Uint8List (murah disalin),
/// bukan diurai ulang pada setiap penerapan.
class ParsedLut {
  const ParsedLut({required this.size, required this.values});

  final int size;
  final Uint8List values;
}

/// Foto kerja pemfilteran: piksel RGBA yang sudah diperkecil ke <= [kFilterWorkingDimension]. Dibuat
/// sekali per sesi lewat [preparePhotosForFiltering] supaya men-decode foto resolusi penuh — tahap
/// paling mahal di tab — tidak diulang pada setiap tap filter. Buffer [rgba] tidak pernah dimutasi
/// oleh penerapan LUT (disalin dulu), jadi aman dipakai ulang antar filter.
class PreparedPhoto {
  const PreparedPhoto({
    required this.width,
    required this.height,
    required this.rgba,
  });

  final int width;
  final int height;
  final Uint8List rgba;
}

/// Mengurai berkas LUT (.cube teks atau atlas PNG hasil unggahan filter) menjadi [ParsedLut].
ParsedLut parseLut(Uint8List bytes) {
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

  return ParsedLut(size: size, values: Uint8List.fromList(values));
}

ParsedLut _parseCubeLut(Uint8List bytes) {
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
  return ParsedLut(size: size, values: Uint8List.fromList(values));
}

/// Entry isolate: menyiapkan foto kerja (decode + perkecil bila melebihi batas) tanpa file sementara,
/// jadi jalur yang sama aman untuk web dan native. [maxDimension] null = tidak diubah ukurannya.
List<PreparedPhoto> preparePhotosForFiltering(Map<String, Object?> parameters) {
  final imageBytesList = parameters['imageBytesList']! as List<Uint8List>;
  final maxDimension = parameters['maxDimension'] as int?;

  return [
    for (final bytes in imageBytesList) _preparePhoto(bytes, maxDimension),
  ];
}

PreparedPhoto _preparePhoto(Uint8List bytes, int? maxDimension) {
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
  final rgba = image.getBytes(order: img.ChannelOrder.rgba);
  decodeTimer.stop();

  debugPrint(
    '[filter] prepare decode+resize ${decodeTimer.elapsedMilliseconds}ms, '
    '${image.width}x${image.height}',
  );
  return PreparedPhoto(width: image.width, height: image.height, rgba: rgba);
}

/// Entry isolate: menerapkan [ParsedLut] pada [PreparedPhoto] dan mengekodenya ke JPEG/PNG.
/// 'jpg' = keluaran JPEG (jauh lebih cepat dienkode dan ±8x lebih kecil daripada PNG, cukup untuk foto);
/// bawaan PNG (tanpa kehilangan) dipertahankan untuk pemanggil lain dan tes.
List<Uint8List> applyLutToPreparedPhotos(Map<String, Object?> parameters) {
  final lut = ParsedLut(
    size: parameters['lutSize']! as int,
    values: parameters['lutValues']! as Uint8List,
  );
  final prepared = parameters['preparedList']! as List<PreparedPhoto>;
  final jpeg = parameters['format'] == 'jpg';

  return [
    for (final photo in prepared) _applyParsedLut(lut, photo, jpeg: jpeg),
  ];
}

Uint8List _applyParsedLut(
  ParsedLut lut,
  PreparedPhoto photo, {
  bool jpeg = false,
}) {
  final filterTimer = Stopwatch()..start();
  final maximumIndex = lut.size - 1;
  final scale = maximumIndex / 255;
  // Salin dulu: foto kerja dipakai ulang antar filter, jadi buffer aslinya tidak boleh dimutasi.
  // Selain itu bekerja langsung pada buffer RGBA padat (bukan objek Pixel per baca/tulis) menjaga
  // penerapan LUT tetap ringan.
  final rgba = Uint8List.fromList(photo.rgba);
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
    width: photo.width,
    height: photo.height,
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
    '[filter] lut ${filterTimer.elapsedMilliseconds}ms, '
    'encode ${encodeTimer.elapsedMilliseconds}ms, '
    '${photo.width}x${photo.height}, ${result.length} bytes',
  );
  return result;
}

/// Applies a .cube LUT without temporary files, so the same path works on web
/// and native platforms. Tersusun atas tahap [parseLut] + [preparePhotosForFiltering] +
/// [applyLutToPreparedPhotos]; pemanggil nyata (EditingViewmodel) memakai tahap-tahap itu
/// langsung supaya foto kerja cukup disiapkan sekali per sesi.
List<Uint8List> applyLutToImages(Map<String, Object> parameters) {
  final lut = parseLut(parameters['lutBytes']! as Uint8List);
  final prepared = preparePhotosForFiltering({
    'imageBytesList': parameters['imageBytesList'],
    'maxDimension': parameters['maxDimension'],
  });

  return applyLutToPreparedPhotos({
    'lutSize': lut.size,
    'lutValues': lut.values,
    'preparedList': prepared,
    'format': parameters['format'],
  });
}
