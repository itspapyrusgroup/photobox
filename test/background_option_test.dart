import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/features/editing/model/background_option.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';

LayoutModel _layout(
  int id, {
  required int slots,
  int width = 1200,
  int height = 1800,
}) {
  return LayoutModel(
    layoutId: id,
    name: 'Layout $id',
    template: TemplateContainerModel(
      template: TemplateModel(
        backgroundColor: '#ffffff',
        width: width,
        height: height,
      ),
      elements: ElementsModel(
        image: const TemplateImageModel(
          height: 1800,
          left: 0,
          shadowColor: '#000000',
          shadowDepth: 0,
          shadowEnabled: false,
          shadowRadius: 0,
          top: 0,
          width: 1200,
          zIndex: 9,
        ),
        photo: [
          for (var i = 0; i < slots; i++)
            TemplatePhotoModel(
              height: 100,
              left: 0,
              photoNumber: i + 1,
              shadowColor: '#000000',
              shadowDepth: 0,
              shadowEnabled: false,
              shadowRadius: 0,
              top: 0,
              width: 100,
              zIndex: i,
            ),
        ],
      ),
    ),
  );
}

LayoutBackgroundModel _background(
  int id, {
  required String layoutBackgroundId,
  int categoryId = 1,
  String categoryName = 'Kategori',
}) {
  return LayoutBackgroundModel(
    backgroundCategoryId: categoryId,
    backgroundId: id,
    backgroundName: 'Latar $id',
    backgroundPosition: BackgroundPosition.front,
    categoryName: categoryName,
    imageUrl: 'backgrounds/$id.png',
    layoutBackgroundId: layoutBackgroundId,
  );
}

void main() {
  test('background bersama digabung satu pilihan; layout muat terbanyak dipilih', () {
    final layout4 = _layout(1, slots: 4);
    final layout6 = _layout(2, slots: 6);
    final offers = [
      LayoutBackgroundOffer(
          layout: layout4, background: _background(1, layoutBackgroundId: 'a')),
      LayoutBackgroundOffer(
          layout: layout6, background: _background(1, layoutBackgroundId: 'b')),
    ];

    final options = resolveBackgroundOptions(
      offers: offers,
      selectedPhotos: 6,
      canvasCount: 1,
      canvasSize: '1205x1795',
    );

    expect(options, hasLength(1));
    expect(options.single.layout.layoutId, 2);
    expect(options.single.background.layoutBackgroundId, 'b');
  });

  test('layout yang slotnya melebihi foto terpilih tidak dipilih', () {
    final layout4 = _layout(1, slots: 4);
    final layout6 = _layout(2, slots: 6);
    final offers = [
      LayoutBackgroundOffer(
          layout: layout4, background: _background(1, layoutBackgroundId: 'a')),
      LayoutBackgroundOffer(
          layout: layout6, background: _background(1, layoutBackgroundId: 'b')),
    ];

    final options = resolveBackgroundOptions(
      offers: offers,
      selectedPhotos: 4,
      canvasCount: 1,
      canvasSize: '1205x1795',
    );

    expect(options.single.layout.layoutId, 1);
  });

  test('tanpa kandidat yang muat, pilih slot paling sedikit', () {
    final layout4 = _layout(1, slots: 4);
    final layout6 = _layout(2, slots: 6);
    final offers = [
      LayoutBackgroundOffer(
          layout: layout4, background: _background(1, layoutBackgroundId: 'a')),
      LayoutBackgroundOffer(
          layout: layout6, background: _background(1, layoutBackgroundId: 'b')),
    ];

    final options = resolveBackgroundOptions(
      offers: offers,
      selectedPhotos: 6,
      canvasCount: 2,
      canvasSize: '1205x1795',
    );

    expect(options.single.layout.layoutId, 1);
  });

  test('orientasi kanvas dipakai sebagai pemecah seri', () {
    final portrait = _layout(1, slots: 6, width: 1200, height: 1800);
    final landscape = _layout(2, slots: 6, width: 1800, height: 1200);
    final offers = [
      LayoutBackgroundOffer(
          layout: portrait,
          background: _background(1, layoutBackgroundId: 'p')),
      LayoutBackgroundOffer(
          layout: landscape,
          background: _background(1, layoutBackgroundId: 'l')),
    ];

    expect(
      resolveBackgroundOptions(
        offers: offers,
        selectedPhotos: 6,
        canvasCount: 1,
        canvasSize: '1205x1795',
      ).single.layout.layoutId,
      1,
    );
    expect(
      resolveBackgroundOptions(
        offers: offers,
        selectedPhotos: 6,
        canvasCount: 1,
        canvasSize: '1795x1205',
      ).single.layout.layoutId,
      2,
    );
  });

  test('kapasitas semua kanvas diperhitungkan', () {
    final layout4 = _layout(1, slots: 4);
    final layout6 = _layout(2, slots: 6);
    final layout8 = _layout(3, slots: 8);
    final offers = [
      LayoutBackgroundOffer(
          layout: layout4, background: _background(1, layoutBackgroundId: 'a')),
      LayoutBackgroundOffer(
          layout: layout6, background: _background(1, layoutBackgroundId: 'b')),
      LayoutBackgroundOffer(
          layout: layout8, background: _background(1, layoutBackgroundId: 'c')),
    ];

    final options = resolveBackgroundOptions(
      offers: offers,
      selectedPhotos: 12,
      canvasCount: 2,
      canvasSize: '1205x1795',
    );

    // 6 slot x 2 kanvas = 12 foto: pas.
    expect(options.single.layout.layoutId, 2);
  });

  test('totalPhotoSlots menjumlahkan slot seluruh kanvas', () {
    expect(
      totalPhotoSlots([
        _layout(1, slots: 4),
        _layout(2, slots: 6),
      ]),
      10,
    );
  });

  test('background berbeda tetap jadi pilihan terpisah dan urutan dipertahankan', () {
    final layout4 = _layout(1, slots: 4);
    final layout6 = _layout(2, slots: 6);
    final offers = [
      LayoutBackgroundOffer(
          layout: layout4, background: _background(10, layoutBackgroundId: 'a')),
      LayoutBackgroundOffer(
          layout: layout6, background: _background(20, layoutBackgroundId: 'b')),
    ];

    final options = resolveBackgroundOptions(
      offers: offers,
      selectedPhotos: 6,
      canvasCount: 1,
      canvasSize: '1205x1795',
    );

    expect(options.map((o) => o.background.backgroundId), [10, 20]);
    expect(options.map((o) => o.layout.layoutId), [1, 2]);
  });
}
