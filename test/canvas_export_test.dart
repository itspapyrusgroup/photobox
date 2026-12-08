import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/canvas_export.dart';

void main() {
  test('Android dibatasi 3000 px, desktop 4000 px', () {
    expect(canvasExportMaxDim(isAndroid: true), 3000);
    expect(canvasExportMaxDim(isAndroid: false), 4000);
  });

  test('pixelRatio membuat sisi terpanjang tepat sebesar maxDim', () {
    expect(canvasExportPixelRatio(600, 1800, 3000), closeTo(3000 / 1800, 1e-9));
    expect(canvasExportPixelRatio(1800, 600, 3000), closeTo(3000 / 1800, 1e-9));
  });

  test('ukuran kanvas tidak valid mengembalikan null', () {
    expect(canvasExportPixelRatio(0, 0, 3000), isNull);
    expect(canvasExportPixelRatio(-1, 10, 3000), 3000 / 10);
    expect(canvasExportPixelRatio(double.nan, double.nan, 3000), isNull);
    expect(canvasExportPixelRatio(double.infinity, 10, 3000), isNull);
  });
}
