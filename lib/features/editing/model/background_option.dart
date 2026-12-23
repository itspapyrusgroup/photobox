import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';

/// Satu pilihan "Latar" pelanggan: background beserta layout yang ditentukannya.
/// Pada alur baru pelanggan hanya memilih latar; layout (susunan slot foto) ikut dari latar tersebut.
class BackgroundOption {
  const BackgroundOption({
    required this.layout,
    required this.background,
  });

  final LayoutModel layout;
  final LayoutBackgroundModel background;
}

/// Pasangan mentah layout + background dari katalog katalog (per layout), sebelum digabung
/// menjadi pilihan latar.
class LayoutBackgroundOffer {
  const LayoutBackgroundOffer({
    required this.layout,
    required this.background,
  });

  final LayoutModel layout;
  final LayoutBackgroundModel background;
}

/// Menggabungkan background semua layout menjadi daftar latar yang bisa dipilih pelanggan.
///
/// Satu background bisa terdaftar di beberapa layout (mis. latar polos yang dipakai lintas
/// layout). Karena pelanggan tidak memilih layout, layout untuk latar itu dipilih otomatis
/// lewat [pickLayoutForBackground].
List<BackgroundOption> resolveBackgroundOptions({
  required List<LayoutBackgroundOffer> offers,
  required int selectedPhotos,
  required int canvasCount,
  String? canvasSize,
}) {
  final grouped = <String, List<LayoutBackgroundOffer>>{};
  final order = <String>[];
  for (final offer in offers) {
    final key = _backgroundKey(offer.background);
    final group = grouped[key];
    if (group == null) {
      grouped[key] = [offer];
      order.add(key);
    } else {
      group.add(offer);
    }
  }

  return [
    for (final key in order)
      _resolveGroup(
        grouped[key]!,
        selectedPhotos: selectedPhotos,
        canvasCount: canvasCount,
        canvasSize: canvasSize,
      ),
  ];
}

String _backgroundKey(LayoutBackgroundModel background) =>
    '${background.backgroundId}|${background.imageUrl}';

BackgroundOption _resolveGroup(
  List<LayoutBackgroundOffer> offers, {
  required int selectedPhotos,
  required int canvasCount,
  String? canvasSize,
}) {
  final uniqueByLayout = <int, LayoutBackgroundOffer>{};
  for (final offer in offers) {
    uniqueByLayout.putIfAbsent(offer.layout.layoutId, () => offer);
  }
  final candidates = uniqueByLayout.values.toList();
  final chosenLayout = pickLayoutForBackground(
    [for (final candidate in candidates) candidate.layout],
    selectedPhotos: selectedPhotos,
    canvasCount: canvasCount,
    canvasSize: canvasSize,
  );
  final chosen = candidates.firstWhere(
    (candidate) => candidate.layout.layoutId == chosenLayout.layoutId,
    orElse: () => candidates.first,
  );
  return BackgroundOption(layout: chosen.layout, background: chosen.background);
}

/// Memilih layout yang paling cocok untuk latar bersama: utamakan yang semua slot fotonya
/// tertutup jumlah foto terpilih (dibagi semua kanvas), lalu orientasi yang sama dengan kanvas,
/// lalu slot terbanyak (bila muat) atau paling sedikit (bila tidak ada yang muat).
LayoutModel pickLayoutForBackground(
  List<LayoutModel> candidates, {
  required int selectedPhotos,
  required int canvasCount,
  String? canvasSize,
}) {
  if (candidates.length == 1) return candidates.first;

  final canvases = canvasCount < 1 ? 1 : canvasCount;
  final photos = selectedPhotos < 0 ? 0 : selectedPhotos;

  bool fits(LayoutModel layout) =>
      photoSlotCount(layout) * canvases <= photos;

  LayoutModel best = candidates.first;
  var bestOrder = 0;

  for (var i = 1; i < candidates.length; i++) {
    final candidate = candidates[i];
    if (_isBetterLayout(
      candidate,
      best,
      fits: fits,
      canvasSize: canvasSize,
      order: i,
      bestOrder: bestOrder,
    )) {
      best = candidate;
      bestOrder = i;
    }
  }
  return best;
}

bool _isBetterLayout(
  LayoutModel candidate,
  LayoutModel current, {
  required bool Function(LayoutModel) fits,
  required String? canvasSize,
  required int order,
  required int bestOrder,
}) {
  final candidateFits = fits(candidate);
  final currentFits = fits(current);
  if (candidateFits != currentFits) return candidateFits;

  final candidateOrientation = _orientationMatches(candidate, canvasSize);
  final currentOrientation = _orientationMatches(current, canvasSize);
  if (candidateOrientation != currentOrientation) return candidateOrientation;

  final candidateSlots = photoSlotCount(candidate);
  final currentSlots = photoSlotCount(current);
  if (candidateSlots != currentSlots) {
    return candidateFits
        ? candidateSlots > currentSlots
        : candidateSlots < currentSlots;
  }
  return order < bestOrder;
}

/// Jumlah slot foto pada template layout.
int photoSlotCount(LayoutModel layout) => layout.template.elements.photo.length;

/// Total slot foto seluruh kanvas (satu slot = satu foto yang tampil di kanvas).
int totalPhotoSlots(Iterable<LayoutModel> layouts) =>
    layouts.fold(0, (sum, layout) => sum + photoSlotCount(layout));

bool _orientationMatches(LayoutModel layout, String? canvasSize) {
  if (canvasSize == null) return false;
  final parts = canvasSize.toLowerCase().split('x');
  if (parts.length != 2) return false;
  final width = int.tryParse(parts[0].trim());
  final height = int.tryParse(parts[1].trim());
  if (width == null || height == null || width == height) return false;

  final templateWidth = layout.template.template.width;
  final templateHeight = layout.template.template.height;
  if (templateWidth == templateHeight) return false;

  return (templateWidth < templateHeight) == (width < height);
}
