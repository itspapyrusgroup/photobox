import 'dart:math' show max;

/// Sisi terpanjang hasil ekspor kanvas (px). Tab Android punya memori terbatas (sering terpakai >90%), jadi dibatasi
/// 3000 px; desktop tetap 4000 px untuk cetak. Nilai 4000 px di Android membuat aplikasi dimatikan sistem saat simpan.
const int kCanvasExportMaxDimAndroid = 3000;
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
