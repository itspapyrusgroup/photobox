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
}
