import 'dart:typed_data';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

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

PhotoFileModel _photo(int i) => PhotoFileModel(
      filePath: 'p$i.png',
      fileBytes: Uint8List.fromList(
        img.encodePng(img.Image(width: 1, height: 1)..setPixelRgb(0, 0, i, 0, 0)),
      ),
    );

void main() {
  // EditingViewmodel membaca Env.APP_ENV (dotenv) saat dibuat; tanpa ini dotenv belum diinisialisasi di tes.
  setUpAll(() => dotenv.testLoad(mergeWith: {'APP_ENV': 'production'}));

  // Bug: pilih 5 foto, pilih filter, kembali ke pemilihan foto, tambah 1 (jadi 6): daftar foto di halaman filter
  // masih 5 foto lama karena hasil filter di-cache per filter.
  test('mengubah foto terpilih membuang hasil filter lama', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 6; i++) _photo(i)]);
    for (var i = 0; i < 5; i++) {
      vm.addSelectedPhotoIndex(i);
    }

    final lut = _lutAtlas();
    await vm.applyFilter(lut);
    var state = container.read(editingViewmodelProvider);
    expect(state.filteredSelectedPhotos, hasLength(5));
    expect(state.cachedFilteredSelectedPhotos, isNotEmpty);

    vm.addSelectedPhotoIndex(5);
    state = container.read(editingViewmodelProvider);
    expect(state.selectedPhotos, hasLength(6));
    expect(state.filteredSelectedPhotos, isNull);
    expect(state.cachedFilteredSelectedPhotos, isEmpty);
    expect(state.selectedFilter, isNull);
    expect(state.ui.selectedFilterId, -1);

    // Memilih filter yang sama lagi harus menghitung ulang untuk 6 foto, bukan memakai cache 5 foto.
    await vm.applyFilter(lut);
    state = container.read(editingViewmodelProvider);
    expect(state.filteredSelectedPhotos, hasLength(6));
  });

  test('membatalkan satu foto juga membuang hasil filter lama', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final vm = container.read(editingViewmodelProvider.notifier);
    vm.addCapturedPhotos([for (var i = 0; i < 3; i++) _photo(i)]);
    for (var i = 0; i < 3; i++) {
      vm.addSelectedPhotoIndex(i);
    }
    await vm.applyFilter(_lutAtlas());

    vm.removeSelectedPhotoIndex(2);
    final state = container.read(editingViewmodelProvider);
    expect(state.selectedPhotos, hasLength(2));
    expect(state.filteredSelectedPhotos, isNull);
    expect(state.cachedFilteredSelectedPhotos, isEmpty);
  });
}
