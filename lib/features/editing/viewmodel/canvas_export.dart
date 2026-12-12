import 'dart:math' show max;

/// Sisi terpanjang hasil ekspor kanvas (px). Perangkat Android dengan RAM terbatas
/// dapat kehabisan memori saat merender dan mengonversi PNG, jadi dibatasi 2048 px.
/// Desktop tetap 4000 px untuk cetak.
const int kCanvasExportMaxDimAndroid = 2048;
const int kCanvasExportMaxDimDesktop = 4000;

int canvasExportMaxDim({required bool isAndroid}) =>
    isAndroid ? kCanvasExportMaxDimAndroid : kCanvasExportMaxDimDesktop;

/// pixelRatio untuk `RenderRepaintBoundary.toImage` agar sisi terpanjang menjadi [maxDim]. Mengembalikan null bila ukuran
/// kanvas tidak valid (nol/negatif/NaN), supaya pemanggil gagal dengan pesan jelas, bukan membuat gambar tak terhingga.
double? canvasExportPixelRatio(double width, double height, int maxDim) {
  final longest = max(width, height);
  if (!longest.isFinite || longest <= 0) return null;
  return maxDim / longest;
}
