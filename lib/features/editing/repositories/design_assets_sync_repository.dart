import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/utils/document_cache.dart';
import 'package:papyrusphotobox/features/editing/model/background_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_category_model.dart';
import 'package:papyrusphotobox/features/editing/repositories/document_thumbnails.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

typedef DesignAssetSyncProgress = void Function(int completed, int total);

/// Satu aset katalog (filter, layout, background, stiker) untuk membandingkan isi server dengan isi tablet.
class DesignAssetItem {
  const DesignAssetItem(this.kind, this.id, this.name);

  /// `filter`, `layout`, `background` (per layout), atau `sticker`.
  final String kind;
  final String id;
  final String name;

  String get key => '$kind:$id';
}

/// Selisih katalog server terhadap katalog yang tersimpan di tablet.
class DesignAssetsDiff {
  const DesignAssetsDiff({
    required this.added,
    required this.removed,
    required this.missingFiles,
    required this.checkedAt,
  });

  /// Jenis aset -> nama aset yang BARU di server (belum ada di katalog tablet).
  final Map<String, List<String>> added;

  /// Jenis aset -> nama aset yang SUDAH DIHAPUS di server (masih ada di katalog tablet).
  final Map<String, List<String>> removed;

  /// Jumlah berkas gambar katalog server yang belum tersimpan di tablet.
  final int missingFiles;
  final DateTime checkedAt;

  int get addedCount => added.values.fold(0, (sum, names) => sum + names.length);
  int get removedCount =>
      removed.values.fold(0, (sum, names) => sum + names.length);

  /// True bila tablet perlu menjalankan Sync.
  bool get needsSync => addedCount > 0 || removedCount > 0 || missingFiles > 0;

  /// Membandingkan katalog [local] (tablet) dengan [remote] (server) berdasarkan kunci `jenis:id`.
  static DesignAssetsDiff compare({
    required Iterable<DesignAssetItem> local,
    required Iterable<DesignAssetItem> remote,
    required int missingFiles,
    DateTime? checkedAt,
  }) {
    final localKeys = {for (final item in local) item.key};
    final remoteKeys = {for (final item in remote) item.key};
    final added = <String, List<String>>{};
    final removed = <String, List<String>>{};
    for (final item in remote) {
      if (!localKeys.contains(item.key)) {
        added.putIfAbsent(item.kind, () => []).add(item.name);
      }
    }
    for (final item in local) {
      if (!remoteKeys.contains(item.key)) {
        removed.putIfAbsent(item.kind, () => []).add(item.name);
      }
    }
    return DesignAssetsDiff(
      added: added,
      removed: removed,
      missingFiles: missingFiles,
      checkedAt: checkedAt ?? DateTime.now(),
    );
  }
}

class DesignAssetsSyncResult {
  const DesignAssetsSyncResult({
    required this.totalFiles,
    required this.downloaded,
    required this.diff,
  });

  /// Seluruh berkas gambar dalam katalog server.
  final int totalFiles;

  /// Berkas yang baru diunduh pada sync ini (sisanya sudah ada di tablet dan tidak diunduh ulang).
  final int downloaded;

  /// Perubahan katalog yang ditemukan sebelum sync (baru/dihapus di server).
  final DesignAssetsDiff diff;

  int get alreadyPresent => totalFiles - downloaded;
}

typedef _FileTask = ({String path, bool thumbnail});

class _Snapshot {
  final items = <DesignAssetItem>[];
  final tasks = <_FileTask>{};
  List<FilterCategoryModel> filterCategories = const [];
  List<LayoutModel> layouts = const [];
  List<StickerCategoryModel> stickerCategories = const [];
  final backgroundCategoryIds = <int, List<int>>{};
}

class DesignAssetsSyncRepository {
  const DesignAssetsSyncRepository(this._ref);

  final WidgetRef _ref;

  /// Membandingkan katalog server dengan katalog tablet TANPA mengubah apa pun di tablet (tidak menulis cache dan tidak
  /// mengunduh gambar). Dipakai untuk memberi tahu apakah tablet perlu di-Sync.
  Future<DesignAssetsDiff> check() async {
    final repository = _ref.read(editingRepositoryProvider);
    final local = await _collect(repository, remote: false);
    final remote = await repository.withoutCatalogPersistence(
      () => _collect(repository, remote: true),
    );
    return DesignAssetsDiff.compare(
      local: local.items,
      remote: remote.items,
      missingFiles: await _countMissing(remote.tasks),
    );
  }

  /// Menyegarkan katalog dari server lalu mengunduh HANYA berkas gambar yang belum ada di tablet.
  Future<DesignAssetsSyncResult> sync({DesignAssetSyncProgress? onProgress}) async {
    final repository = _ref.read(editingRepositoryProvider);

    // Katalog tablet dibaca SEBELUM katalog server menimpa cache, agar selisihnya (baru/dihapus) bisa dilaporkan.
    final local = await _collect(repository, remote: false);
    final remote = await _collect(repository, remote: true);
    final diff = DesignAssetsDiff.compare(
      local: local.items,
      remote: remote.items,
      missingFiles: 0,
    );

    final missing = <_FileTask>[];
    for (final task in remote.tasks) {
      if (!await _isCached(task)) missing.add(task);
    }

    var completed = 0;
    onProgress?.call(completed, missing.length);
    for (final task in missing) {
      if (task.thumbnail) {
        final provider = getDocumentThumbnailProvider(task.path);
        final bytes = await _ref.read(provider.future);
        _ref.invalidate(provider);
        if (bytes == null || bytes.isEmpty) {
          throw StateError('Thumbnail asset is empty: ${task.path}');
        }
      } else {
        final provider = getDocumentProvider(task.path);
        final bytes = await _ref.read(provider.future);
        _ref.invalidate(provider);
        if (bytes == null || bytes.isEmpty) {
          throw StateError('Asset is empty: ${task.path}');
        }
      }
      completed++;
      onProgress?.call(completed, missing.length);
    }

    _ref.invalidate(getFilterCategoriesProvider);
    for (final category in remote.filterCategories) {
      _ref.invalidate(getFiltersProvider(category.filterCategoryId));
    }
    _ref.invalidate(getLayoutsProvider);
    for (final layout in remote.layouts) {
      final layoutId = layout.layoutId;
      _ref.invalidate(getBackgroundCategoriesProvider(layoutId));
      _ref.invalidate(getLayoutBackgroundsProvider(layoutId, null));
      for (final categoryId in remote.backgroundCategoryIds[layoutId] ?? []) {
        _ref.invalidate(getLayoutBackgroundsProvider(layoutId, categoryId));
      }
    }
    _ref.invalidate(getStickerCategoriesProvider);
    for (final category in remote.stickerCategories) {
      _ref.invalidate(getStickersProvider(category.stickerCategoryId));
    }

    return DesignAssetsSyncResult(
      totalFiles: remote.tasks.length,
      downloaded: completed,
      diff: diff,
    );
  }

  Future<bool> _isCached(_FileTask task) => hasDocumentInCache(
        task.thumbnail
            ? '${task.path}.w$documentThumbnailWidth'
            : task.path,
      );

  Future<int> _countMissing(Set<_FileTask> tasks) async {
    var missing = 0;
    for (final task in tasks) {
      if (!await _isCached(task)) missing++;
    }
    return missing;
  }

  /// Hasil baca katalog: bila [remote], kegagalan dilempar (sync/cek dibatalkan); bila dari tablet, katalog yang belum
  /// pernah di-sync dianggap kosong.
  T _read<F extends Object, T>(
    Either<F, T> result, {
    required bool remote,
    required T fallback,
  }) =>
      result.fold<T>(
        (failure) {
          if (remote) throw failure;
          return fallback;
        },
        (value) => value,
      );

  /// Menelusuri seluruh katalog (dari server bila [remote], dari cache tablet bila tidak) dan mengumpulkan aset serta
  /// daftar berkas gambar yang dibutuhkan.
  Future<_Snapshot> _collect(
    EditingRepository repository, {
    required bool remote,
  }) async {
    final snapshot = _Snapshot();

    final filterCategories = _read(
      await repository.getFilterCategories(forceRefresh: remote),
      remote: remote,
      fallback: const <FilterCategoryModel>[],
    );
    snapshot.filterCategories = [...filterCategories];
    for (final category in filterCategories) {
      final filters = _read(
        await repository.getFilters(
          category.filterCategoryId,
          forceRefresh: remote,
        ),
        remote: remote,
        fallback: const <FilterModel>[],
      );
      for (final filter in filters) {
        snapshot.items.add(DesignAssetItem(
          'filter',
          '${filter.filterId}',
          filter.name,
        ));
        if (filter.fileUrl.isNotEmpty) {
          snapshot.tasks.add((path: filter.fileUrl, thumbnail: false));
        }
      }
    }

    final layouts = _read(
      await repository.getLayouts(forceRefresh: remote),
      remote: remote,
      fallback: const <LayoutModel>[],
    );
    snapshot.layouts = [...layouts];
    for (final layout in layouts) {
      snapshot.items.add(DesignAssetItem(
        'layout',
        '${layout.layoutId}',
        layout.name,
      ));

      final categories = _read(
        await repository.getBackgroundCategories(
          layout.layoutId,
          forceRefresh: remote,
        ),
        remote: remote,
        fallback: const <BackgroundCategoryModel>[],
      );
      snapshot.backgroundCategoryIds[layout.layoutId] =
          categories.map((category) => category.backgroundCategoryId).toList();

      var skip = 0;
      while (true) {
        final page = _read(
          await repository.getLayoutBackgroundPage(
            layout.layoutId,
            null,
            skip: skip,
            limit: backgroundPageSize,
            forceRefresh: remote,
          ),
          remote: remote,
          fallback: const LayoutBackgroundPage(items: [], totalCount: 0),
        );
        for (final background in page.items) {
          snapshot.items.add(DesignAssetItem(
            'background',
            '${layout.layoutId}:${background.backgroundId}',
            '${background.backgroundName} (${layout.name})',
          ));
          if (background.imageUrl.isNotEmpty) {
            snapshot.tasks
              ..add((path: background.imageUrl, thumbnail: false))
              ..add((path: background.imageUrl, thumbnail: true));
          }
        }
        if (page.items.isEmpty || page.items.length < backgroundPageSize) break;
        skip += page.items.length;
      }
    }

    final stickerCategories = _read(
      await repository.getStickerCategories(forceRefresh: remote),
      remote: remote,
      fallback: const <StickerCategoryModel>[],
    );
    snapshot.stickerCategories = [...stickerCategories];
    for (final category in stickerCategories) {
      var skip = 0;
      while (true) {
        final page = _read(
          await repository.getStickerPage(
            category.stickerCategoryId,
            skip: skip,
            limit: stickerPageSize,
            forceRefresh: remote,
          ),
          remote: remote,
          fallback: const StickerPage(items: [], totalCount: 0),
        );
        for (final sticker in page.items) {
          snapshot.items.add(DesignAssetItem(
            'sticker',
            '${sticker.stickerId}',
            sticker.name,
          ));
          if (sticker.imageUrl.isNotEmpty) {
            snapshot.tasks
              ..add((path: sticker.imageUrl, thumbnail: false))
              ..add((path: sticker.imageUrl, thumbnail: true));
          }
        }
        if (page.items.isEmpty || page.items.length < stickerPageSize) break;
        skip += page.items.length;
      }
    }

    return snapshot;
  }
}
