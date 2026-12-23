import 'dart:typed_data';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

PhotoFileModel _photo(int i) => PhotoFileModel(
      filePath: 'p$i.png',
      fileBytes: Uint8List.fromList(
        img.encodePng(
            img.Image(width: 1, height: 1)..setPixelRgb(0, 0, i, 0, 0)),
      ),
    );

Uint8List _lutAtlas() {
  const size = 2;
  final atlas = img.Image(width: size * size, height: size);
  for (var blue = 0; blue < size; blue++) {
    for (var green = 0; green < size; green++) {
      for (var red = 0; red < size; red++) {
        atlas.setPixelRgb(
            red + blue * size, green, (1 - red) * 255, green * 255, blue * 255);
      }
    }
  }
  return Uint8List.fromList(img.encodePng(atlas));
}

LayoutModel _layout(int id, List<int> slotZIndexes) {
  return LayoutModel(
    layoutId: id,
    name: 'Layout $id',
    template: TemplateContainerModel(
      template: const TemplateModel(
        backgroundColor: '#ffffff',
        width: 1200,
        height: 1800,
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
          for (var i = 0; i < slotZIndexes.length; i++)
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
              zIndex: slotZIndexes[i],
            ),
        ],
      ),
    ),
  );
}

CanvasModel _canvas(String id, LayoutModel layout) => CanvasModel(
      id: id,
      photos: const {},
      layout: layout,
      stickers: const [],
    );

void main() {
  setUpAll(() => dotenv.testLoad(mergeWith: {'APP_ENV': 'production'}));

  test('memilih latar mengganti layout dan mengisi semua slot dengan foto terpilih',
      () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 6; i++) _photo(i)]);
    for (var i = 0; i < 6; i++) {
      vm.addSelectedPhotoIndex(i);
    }
    final awal = _layout(1, [0]);
    final target = _layout(2, [10, 11, 12, 13]);
    vm.setCanvases([_canvas('canvas-0', awal)]);

    vm.applyLayoutForBackground(0, target);

    final state = container.read(editingViewmodelProvider);
    expect(state.canvases.single.layout.layoutId, 2);
    expect(state.canvases.single.photos.keys.toSet(), {10, 11, 12, 13});
    final selected = state.selectedPhotos;
    for (var slot = 0; slot < 4; slot++) {
      expect(
        state.canvases.single.photos[10 + slot]!.imageByte,
        same(selected[slot].fileBytes),
      );
    }
    expect(state.isLayoutPageCompleted, isTrue);
  });

  test('slot lebih banyak dari foto terpilih diisi berulang', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 2; i++) _photo(i)]);
    vm.addSelectedPhotoIndex(0);
    vm.addSelectedPhotoIndex(1);
    vm.setCanvases([_canvas('canvas-0', _layout(1, [0, 1, 2, 3]))]);

    vm.applyLayoutForBackground(0, _layout(2, [0, 1, 2, 3]));

    final state = container.read(editingViewmodelProvider);
    final selected = state.selectedPhotos;
    expect(state.canvases.single.photos, hasLength(4));
    for (var slot = 0; slot < 4; slot++) {
      expect(
        state.canvases.single.photos[slot]!.imageByte,
        same(selected[slot % 2].fileBytes),
      );
    }
    expect(state.isLayoutPageCompleted, isTrue);
  });

  test('dua kanvas berbagi foto terpilih secara berurutan', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 3; i++) _photo(i)]);
    for (var i = 0; i < 3; i++) {
      vm.addSelectedPhotoIndex(i);
    }
    final layout = _layout(1, [0, 1]);
    vm.setCanvases([
      _canvas('canvas-0', layout),
      _canvas('canvas-1', layout),
    ]);

    vm.applyLayoutForBackground(0, layout);

    final state = container.read(editingViewmodelProvider);
    final selected = state.selectedPhotos;
    expect(state.canvases[0].photos[0]!.imageByte, same(selected[0].fileBytes));
    expect(state.canvases[0].photos[1]!.imageByte, same(selected[1].fileBytes));
    expect(state.canvases[1].photos[0]!.imageByte, same(selected[2].fileBytes));
    expect(state.canvases[1].photos[1]!.imageByte, same(selected[0].fileBytes));
  });

  test('mengubah pilihan foto menyegarkan foto kanvas yang sudah terpasang', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 4; i++) _photo(i)]);
    for (var i = 0; i < 4; i++) {
      vm.addSelectedPhotoIndex(i);
    }
    final layout = _layout(1, [0, 1]);
    vm.setCanvases([_canvas('canvas-0', layout)]);
    vm.applyLayoutForBackground(0, layout);

    vm.removeSelectedPhotoIndex(0);

    final state = container.read(editingViewmodelProvider);
    final selected = state.selectedPhotos;
    expect(selected, hasLength(3));
    expect(state.canvases.single.photos[0]!.imageByte,
        same(selected[0].fileBytes));
    expect(state.canvases.single.photos[1]!.imageByte,
        same(selected[1].fileBytes));
  });

  test('menerapkan filter setelah latar memakai byte hasil filter di kanvas',
      () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 2; i++) _photo(i)]);
    vm.addSelectedPhotoIndex(0);
    vm.addSelectedPhotoIndex(1);
    final layout = _layout(1, [0, 1]);
    vm.setCanvases([_canvas('canvas-0', layout)]);
    vm.applyLayoutForBackground(0, layout);

    await vm.applyFilter(_lutAtlas());

    final state = container.read(editingViewmodelProvider);
    final filtered = state.filteredSelectedPhotos!;
    expect(state.canvases.single.photos[0]!.imageByte,
        same(filtered[0].fileBytes));
    expect(state.canvases.single.photos[1]!.imageByte,
        same(filtered[1].fileBytes));
  });

  test('ganti layout membuang foto dari zIndex layout lama', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 2; i++) _photo(i)]);
    vm.addSelectedPhotoIndex(0);
    vm.addSelectedPhotoIndex(1);
    vm.setCanvases([_canvas('canvas-0', _layout(1, [0, 1]))]);
    vm.applyLayoutForBackground(0, _layout(1, [0, 1]));

    vm.applyLayoutForBackground(0, _layout(2, [20, 21]));

    final photos = container.read(editingViewmodelProvider).canvases.single.photos;
    expect(photos.keys.toSet(), {20, 21});
  });

  test('swapCanvasPhotos menukar foto antar slot', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 4; i++) _photo(i)]);
    for (var i = 0; i < 4; i++) {
      vm.addSelectedPhotoIndex(i);
    }
    final layout = _layout(1, [0, 1, 2, 3]);
    vm.setCanvases([_canvas('canvas-0', layout)]);
    vm.applyLayoutForBackground(0, layout);

    vm.swapCanvasPhotos(0, 0, 2);

    final state = container.read(editingViewmodelProvider);
    final selected = state.selectedPhotos;
    final photos = state.canvases.single.photos;
    expect(photos[0]!.imageByte, same(selected[2].fileBytes));
    expect(photos[2]!.imageByte, same(selected[0].fileBytes));
    expect(photos[1]!.imageByte, same(selected[1].fileBytes));
    expect(photos[3]!.imageByte, same(selected[3].fileBytes));
  });

  test('tukar posisi tetap bertahan setelah ganti filter (termasuk cache)', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 4; i++) _photo(i)]);
    for (var i = 0; i < 4; i++) {
      vm.addSelectedPhotoIndex(i);
    }
    final layout = _layout(1, [0, 1, 2, 3]);
    vm.setCanvases([_canvas('canvas-0', layout)]);
    vm.applyLayoutForBackground(0, layout);
    vm.swapCanvasPhotos(0, 0, 2);

    final lut = _lutAtlas();
    await vm.applyFilter(lut);

    var state = container.read(editingViewmodelProvider);
    var filtered = state.filteredSelectedPhotos!;
    expect(state.canvases.single.photos[0]!.imageByte,
        same(filtered[2].fileBytes));
    expect(state.canvases.single.photos[2]!.imageByte,
        same(filtered[0].fileBytes));

    // Jalur cache filter yang sama juga mempertahankan posisi.
    await vm.applyFilter(lut);
    state = container.read(editingViewmodelProvider);
    filtered = state.filteredSelectedPhotos!;
    expect(state.canvases.single.photos[0]!.imageByte,
        same(filtered[2].fileBytes));
    expect(state.canvases.single.photos[2]!.imageByte,
        same(filtered[0].fileBytes));
  });

  test('swapCanvasPhotos memindahkan foto ke slot kosong', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    final photo = _photo(0);
    vm.addCapturedPhotos([photo]);
    vm.addSelectedPhotoIndex(0);
    vm.setCanvases([_canvas('canvas-0', _layout(1, [0, 1, 2]))]);
    vm.setCanvasPhoto(
      0,
      CanvasPhotoModel(
        id: 2,
        imageByte: photo.fileBytes,
        settings: const CanvasPhotoSettingsModel(),
      ),
    );

    vm.swapCanvasPhotos(0, 2, 0);

    final photos =
        container.read(editingViewmodelProvider).canvases.single.photos;
    expect(photos.keys.toSet(), {0});
    expect(photos[0]!.imageByte, same(photo.fileBytes));
  });
}
