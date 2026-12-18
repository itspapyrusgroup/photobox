import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/features/editing/repositories/design_assets_sync_repository.dart';

DesignAssetItem _bg(int layout, int id, String name) =>
    DesignAssetItem('background', '$layout:$id', name);

void main() {
  test('tanpa selisih: tablet sama dengan server', () {
    final items = [
      const DesignAssetItem('filter', '1', 'Warm'),
      _bg(1, 10, 'Pantai'),
    ];
    final diff = DesignAssetsDiff.compare(
      local: items,
      remote: items,
      missingFiles: 0,
    );
    expect(diff.needsSync, isFalse);
    expect(diff.addedCount, 0);
    expect(diff.removedCount, 0);
  });

  test('aset baru dan yang dihapus di server dilaporkan per jenis', () {
    final diff = DesignAssetsDiff.compare(
      local: [
        const DesignAssetItem('sticker', '1', 'Bintang'),
        const DesignAssetItem('sticker', '2', 'Hati'),
        _bg(1, 10, 'Pantai'),
      ],
      remote: [
        const DesignAssetItem('sticker', '1', 'Bintang'),
        const DesignAssetItem('sticker', '3', 'Bulan'),
        _bg(1, 10, 'Pantai'),
        _bg(1, 11, 'Gunung'),
      ],
      missingFiles: 0,
    );
    expect(diff.needsSync, isTrue);
    expect(diff.added['sticker'], ['Bulan']);
    expect(diff.added['background'], ['Gunung']);
    expect(diff.removed['sticker'], ['Hati']);
    expect(diff.removed.containsKey('background'), isFalse);
    expect(diff.addedCount, 2);
    expect(diff.removedCount, 1);
  });

  test('background yang sama di layout lain dihitung sebagai aset baru', () {
    final diff = DesignAssetsDiff.compare(
      local: [_bg(1, 10, 'Pantai')],
      remote: [_bg(1, 10, 'Pantai'), _bg(2, 10, 'Pantai')],
      missingFiles: 0,
    );
    expect(diff.addedCount, 1);
  });

  test('gambar yang belum terunduh saja sudah berarti perlu sync', () {
    final diff = DesignAssetsDiff.compare(
      local: const [DesignAssetItem('filter', '1', 'Warm')],
      remote: const [DesignAssetItem('filter', '1', 'Warm')],
      missingFiles: 4,
    );
    expect(diff.addedCount, 0);
    expect(diff.needsSync, isTrue);
  });

  test('tablet yang belum pernah sync: semua aset server dianggap baru', () {
    final diff = DesignAssetsDiff.compare(
      local: const [],
      remote: const [
        DesignAssetItem('filter', '1', 'Warm'),
        DesignAssetItem('sticker', '1', 'Bintang'),
      ],
      missingFiles: 2,
    );
    expect(diff.addedCount, 2);
    expect(diff.needsSync, isTrue);
  });
}
