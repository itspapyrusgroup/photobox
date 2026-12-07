import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:papyrusphotobox/core/utils/image.dart';

void main() {
  test('foto kecil dikembalikan apa adanya', () async {
    final bytes = Uint8List.fromList([1, 2, 3]);
    expect(identical(await shrinkImageForUpload(bytes), bytes), isTrue);
  });

  test('foto besar diperkecil menjadi JPEG yang lebih kecil dari aslinya', () async {
    final image = img.Image(width: 1200, height: 800);
    for (var y = 0; y < image.height; y++) {
      for (var x = 0; x < image.width; x++) {
        image.setPixelRgb(x, y, (x * 7 + y * 13) % 256, (x * 3) % 256, (y * 5) % 256);
      }
    }
    final png = Uint8List.fromList(img.encodePng(image));

    final out = await shrinkImageForUpload(png, maxBytes: 1000, maxDimension: 600);

    final decoded = img.decodeImage(out)!;
    expect(decoded.width, 600);
    expect(decoded.height, 400);
    expect(out.length, lessThan(png.length));
  });

  test('berkas yang bukan gambar dikembalikan apa adanya', () async {
    final junk = Uint8List.fromList(List<int>.filled(5000, 7));
    final out = await shrinkImageForUpload(junk, maxBytes: 1000);
    expect(out, junk);
  });
}
