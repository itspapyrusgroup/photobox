import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:papyrusphotobox/core/utils/lut_processing.dart';

void main() {
  test('applies the PNG LUT atlas format used by filter uploads', () {
    const size = 2;
    final lutAtlas = img.Image(width: size * size, height: size);
    for (var blue = 0; blue < size; blue++) {
      for (var green = 0; green < size; green++) {
        for (var red = 0; red < size; red++) {
          lutAtlas.setPixelRgb(
            red + blue * size,
            green,
            (1 - red) * 255,
            green * 255,
            blue * 255,
          );
        }
      }
    }

    final source = img.Image(width: 1, height: 1)..setPixelRgb(0, 0, 255, 0, 0);
    final result = applyLutToImages({
      'lutBytes': Uint8List.fromList(img.encodePng(lutAtlas)),
      'imageBytesList': [Uint8List.fromList(img.encodePng(source))],
    });

    final filtered = img.decodeImage(result.single)!.getPixel(0, 0);
    expect(filtered.r.round(), 0);
    expect(filtered.g.round(), 0);
    expect(filtered.b.round(), 0);
  });

  test('format jpg menghasilkan JPEG yang bisa dibaca dan warnanya tetap benar', () {
    const size = 2;
    final lutAtlas = img.Image(width: size * size, height: size);
    for (var blue = 0; blue < size; blue++) {
      for (var green = 0; green < size; green++) {
        for (var red = 0; red < size; red++) {
          // Inversi merah: merah penuh -> hitam pada kanal merah.
          lutAtlas.setPixelRgb(
            red + blue * size,
            green,
            (1 - red) * 255,
            green * 255,
            blue * 255,
          );
        }
      }
    }
    final source = img.Image(width: 16, height: 16);
    for (final p in source) {
      p.setRgb(255, 0, 0);
    }

    final result = applyLutToImages({
      'lutBytes': Uint8List.fromList(img.encodePng(lutAtlas)),
      'imageBytesList': [Uint8List.fromList(img.encodePng(source))],
      'format': 'jpg',
    });

    // Tanda tangan JPEG: FF D8.
    expect(result.single[0], 0xFF);
    expect(result.single[1], 0xD8);
    final filtered = img.decodeImage(result.single)!.getPixel(8, 8);
    expect(filtered.r.round(), lessThan(12));
    expect(filtered.g.round(), lessThan(12));
    expect(filtered.b.round(), lessThan(12));
  });

  Uint8List buildInversionLutAtlas() {
    const size = 2;
    final lutAtlas = img.Image(width: size * size, height: size);
    for (var blue = 0; blue < size; blue++) {
      for (var green = 0; green < size; green++) {
        for (var red = 0; red < size; red++) {
          // Inversi merah: merah penuh -> hitam pada kanal merah.
          lutAtlas.setPixelRgb(
            red + blue * size,
            green,
            (1 - red) * 255,
            green * 255,
            blue * 255,
          );
        }
      }
    }
    return Uint8List.fromList(img.encodePng(lutAtlas));
  }

  Uint8List buildRedPhotoBytes({int width = 16, int height = 16}) {
    final source = img.Image(width: width, height: height);
    for (final p in source) {
      p.setRgb(255, 0, 0);
    }
    return Uint8List.fromList(img.encodePng(source));
  }

  test('pipeline prepare+apply identik dengan applyLutToImages sekali jalan', () {
    final lutBytes = buildInversionLutAtlas();
    final photoBytes = buildRedPhotoBytes();

    final direct = applyLutToImages({
      'lutBytes': lutBytes,
      'imageBytesList': [photoBytes],
      'maxDimension': kFilterWorkingDimension,
      'format': 'jpg',
    });

    // Jalur bertahap yang dipakai EditingViewmodel: siapkan sekali, terapkan tiap tap.
    final prepared = preparePhotosForFiltering({
      'imageBytesList': [photoBytes],
      'maxDimension': kFilterWorkingDimension,
    });
    final lut = parseLut(lutBytes);
    final staged = applyLutToPreparedPhotos({
      'lutSize': lut.size,
      'lutValues': lut.values,
      'preparedList': prepared,
      'format': 'jpg',
    });

    expect(staged.single, direct.single);
  });

  test('prepare mengecilkan sisi terpanjang ke batas dan rasio tetap terjaga', () {
    final photoBytes = buildRedPhotoBytes(width: 2800, height: 1400);

    final prepared = preparePhotosForFiltering({
      'imageBytesList': [photoBytes],
      'maxDimension': kFilterWorkingDimension,
    }).single;

    expect(prepared.width, kFilterWorkingDimension);
    expect(prepared.height, kFilterWorkingDimension ~/ 2);
    expect(prepared.rgba.length, prepared.width * prepared.height * 4);
  });

  test('prepare tanpa maxDimension tidak mengubah ukuran (perilaku lama)', () {
    final photoBytes = buildRedPhotoBytes(width: 50, height: 40);

    final prepared = preparePhotosForFiltering({
      'imageBytesList': [photoBytes],
    }).single;

    expect(prepared.width, 50);
    expect(prepared.height, 40);
  });

  test('prepared dipakai ulang antar filter tanpa termutasi', () {
    final lutBytes = buildInversionLutAtlas();
    final photoBytes = buildRedPhotoBytes();
    final prepared = preparePhotosForFiltering({
      'imageBytesList': [photoBytes],
      'maxDimension': kFilterWorkingDimension,
    }).single;
    final rgbaSebelum = Uint8List.fromList(prepared.rgba);

    final lut = parseLut(lutBytes);
    applyLutToPreparedPhotos({
      'lutSize': lut.size,
      'lutValues': lut.values,
      'preparedList': [prepared],
      'format': 'jpg',
    });
    // Foto kerja tidak berubah: tap filter berikutnya memakai data yang sama.
    expect(prepared.rgba, rgbaSebelum);
  });

  test('format bmp menghasilkan BMP 24-bit lossless yang bisa dibaca', () {
    final lutBytes = buildInversionLutAtlas();
    final photoBytes = buildRedPhotoBytes(width: 16, height: 16);

    final result = applyLutToImages({
      'lutBytes': lutBytes,
      'imageBytesList': [photoBytes],
      'format': 'bmp',
    });

    final bytes = result.single;
    expect(bytes[0], 0x42); // 'B'
    expect(bytes[1], 0x4D); // 'M'
    final width = bytes[18] | (bytes[19] << 8);
    final height = bytes[22] | (bytes[23] << 8);
    expect(width, 16);
    expect(height, 16);

    final decoded = img.decodeBmp(bytes);
    expect(decoded, isNotNull);
    final pixel = decoded!.getPixel(8, 8);
    expect(pixel.r.round(), lessThan(12));
    expect(pixel.g.round(), lessThan(12));
    expect(pixel.b.round(), lessThan(12));
  });
}
