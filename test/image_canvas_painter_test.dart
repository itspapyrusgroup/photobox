import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/painters/image_canvas_painter.dart';

/// Stiker digeser dengan mengubah objek di dalam daftar yang SAMA, jadi pelukis harus selalu menggambar ulang;
/// kalau tidak, gerakan stiker baru tampak saat ada pemicu repaint lain (terasa patah-patah).
void main() {
  test('pelukis stiker menggambar ulang walau daftar yang sama dengan isi yang berubah', () {
    final sticker = CanvasStickerModel(
      id: '1',
      imageBytes: Uint8List(0),
      position: const Offset(10, 10),
      size: const Size(100, 100),
      rotation: 0,
    );
    final items = [sticker];

    final before = ImageCanvasPainter(imageItems: items, selectedImageIndex: 0);
    sticker.position += const Offset(30, 0); // seret: objek yang sama diubah langsung
    final after = ImageCanvasPainter(imageItems: items, selectedImageIndex: 0);

    expect(after.shouldRepaint(before), isTrue);
  });
}
