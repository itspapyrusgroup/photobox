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
}
