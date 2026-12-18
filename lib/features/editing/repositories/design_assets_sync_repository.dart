import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/editing/repositories/document_thumbnails.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

typedef DesignAssetSyncProgress = void Function(int completed, int total);

class DesignAssetsSyncRepository {
  const DesignAssetsSyncRepository(this._ref);

  final WidgetRef _ref;

  Future<int> sync({DesignAssetSyncProgress? onProgress}) async {
    final repository = _ref.read(editingRepositoryProvider);
    final tasks = <({String path, bool thumbnail})>{};

    final filterCategories = (await repository.getFilterCategories(
      forceRefresh: true,
    ))
        .fold((failure) => throw failure, (categories) => categories);
    for (final category in filterCategories) {
      final filters = (await repository.getFilters(
        category.filterCategoryId,
        forceRefresh: true,
      ))
          .fold((failure) => throw failure, (filters) => filters);
      for (final filter in filters) {
        if (filter.fileUrl.isNotEmpty) {
          tasks.add((path: filter.fileUrl, thumbnail: false));
        }
      }
    }

    final layouts = (await repository.getLayouts(forceRefresh: true))
        .fold((failure) => throw failure, (layouts) => layouts);
    final backgroundCategoryIds = <int, List<int>>{};
    for (final layout in layouts) {
      final categories = await repository.getBackgroundCategories(
        layout.layoutId,
        forceRefresh: true,
      );
      backgroundCategoryIds[layout.layoutId] = categories
          .fold((failure) => throw failure, (categories) => categories)
          .map((category) => category.backgroundCategoryId)
          .toList();

      var skip = 0;
      while (true) {
        final result = await repository.getLayoutBackgroundPage(
          layout.layoutId,
          null,
          skip: skip,
          limit: backgroundPageSize,
          forceRefresh: true,
        );
        final page = result.fold((failure) => throw failure, (page) => page);
        for (final background in page.items) {
          if (background.imageUrl.isNotEmpty) {
            await updateCachedBackgroundImagePath(
              backgroundId: background.layoutBackgroundId,
              imagePath: background.imageUrl,
            );
            tasks
              ..add((path: background.imageUrl, thumbnail: false))
              ..add((path: background.imageUrl, thumbnail: true));
          }
        }
        if (page.items.length < backgroundPageSize) break;
        skip += page.items.length;
      }
    }

    final stickerCategories = await repository.getStickerCategories(
      forceRefresh: true,
    );
    final categories = stickerCategories.fold(
      (failure) => throw failure,
      (categories) => categories,
    );
    for (final category in categories) {
      var skip = 0;
      while (true) {
        final result = await repository.getStickerPage(
          category.stickerCategoryId,
          skip: skip,
          limit: stickerPageSize,
          forceRefresh: true,
        );
        final page = result.fold((failure) => throw failure, (page) => page);
        for (final sticker in page.items) {
          if (sticker.imageUrl.isNotEmpty) {
            tasks.add((path: sticker.imageUrl, thumbnail: false));
          }
        }
        if (page.items.length < stickerPageSize) break;
        skip += page.items.length;
      }
    }

    var completed = 0;
    onProgress?.call(completed, tasks.length);
    for (final task in tasks) {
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
      onProgress?.call(completed, tasks.length);
    }

    _ref.invalidate(getFilterCategoriesProvider);
    for (final category in filterCategories) {
      _ref.invalidate(getFiltersProvider(category.filterCategoryId));
    }
    _ref.invalidate(getLayoutsProvider);
    for (final layout in layouts) {
      _ref.invalidate(getBackgroundCategoriesProvider(layout.layoutId));
      _ref.invalidate(getLayoutBackgroundsProvider(layout.layoutId, null));
      for (final categoryId in backgroundCategoryIds[layout.layoutId] ?? []) {
        _ref.invalidate(
          getLayoutBackgroundsProvider(layout.layoutId, categoryId),
        );
      }
    }
    _ref.invalidate(getStickerCategoriesProvider);
    for (final category in categories) {
      _ref.invalidate(getStickersProvider(category.stickerCategoryId));
    }

    return completed;
  }
}
