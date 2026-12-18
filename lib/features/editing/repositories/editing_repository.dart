import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/editing/model/background_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/model/photos_submit_request_model.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_model.dart';
import 'package:papyrusphotobox/features/editing/model/submitted_photo_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'editing_repository.g.dart';

const editingAssetPageSize = 20;
const backgroundPageSize = 10;
const stickerPageSize = 10;

class LayoutBackgroundPage {
  const LayoutBackgroundPage({
    required this.items,
    this.totalCount,
    this.totalPages,
  });

  final List<LayoutBackgroundModel> items;
  final int? totalCount;
  final int? totalPages;

  int? get pageCount =>
      totalPages ??
      (totalCount == null ? null : (totalCount! / backgroundPageSize).ceil());
}

class StickerPage {
  const StickerPage({
    required this.items,
    this.totalCount,
    this.totalPages,
  });

  final List<StickerModel> items;
  final int? totalCount;
  final int? totalPages;

  int? get pageCount =>
      totalPages ??
      (totalCount == null ? null : (totalCount! / stickerPageSize).ceil());
}

@riverpod
EditingRepository editingRepository(Ref ref) => EditingRepository(ref);

class EditingRepository {
  const EditingRepository(this._ref);

  final Ref _ref;

  Future<Object?> _readCatalogCache(String key) async {
    try {
      final bytes = await getDocumentFromCache('editing/catalog/$key.json');
      if (bytes == null) return null;
      return jsonDecode(utf8.decode(bytes));
    } catch (_) {
      return null;
    }
  }

  // static: konstruktor repository bersifat const sehingga tidak boleh punya field yang berubah.
  static bool _persistCatalog = true;

  /// Menjalankan [body] tanpa menulis cache katalog. Dipakai "Cek pembaruan": katalog server diambil hanya untuk
  /// dibandingkan, tanpa menimpa katalog lokal sebelum pengguna menjalankan Sync.
  Future<T> withoutCatalogPersistence<T>(Future<T> Function() body) async {
    final previous = _persistCatalog;
    _persistCatalog = false;
    try {
      return await body();
    } finally {
      _persistCatalog = previous;
    }
  }

  Future<void> _writeCatalogCache(String key, Object value) async {
    if (!_persistCatalog) return;
    await saveDocumentToCache(
      'editing/catalog/$key.json',
      Uint8List.fromList(utf8.encode(jsonEncode(value))),
    );
  }

  String _backgroundPageCacheKey(
    int branchId,
    int layoutId,
    int? categoryId,
    int skip,
    int limit,
  ) =>
      'backgrounds/branch-$branchId/layout-$layoutId/'
      'category-${categoryId ?? "all"}/$skip-$limit';

  Future<List<LayoutBackgroundModel>?> _readCachedBackgroundCatalog(
    int branchId,
    int layoutId,
  ) async {
    final items = <LayoutBackgroundModel>[];
    var skip = 0;
    while (true) {
      final cached = await _readCatalogCache(_backgroundPageCacheKey(
        branchId,
        layoutId,
        null,
        skip,
        backgroundPageSize,
      ));
      if (cached is! Map) return null;
      final page = Map<String, dynamic>.from(cached);
      final rawItems = page['items'];
      if (rawItems is! List) return null;
      final pageItems = rawItems
          .map((item) => LayoutBackgroundModelMapper.fromMap(
              Map<String, dynamic>.from(item as Map)))
          .toList();
      items.addAll(pageItems);
      if (pageItems.length < backgroundPageSize) return items;
      skip += pageItems.length;
    }
  }

  Future<Either<Failure, List<SubmittedPhotoModel>>> submitPhotos(
    PhotosSubmitRequestModel photosSubmitRequest,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/transaction/photos/submit'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: photosSubmitRequest.toJson(),
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as List<dynamic>);
        final result =
            data.map((e) => SubmittedPhotoModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }

  Future<Either<AppFailure, List<FilterCategoryModel>>> getFilterCategories(
      {bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = await _readCatalogCache('filter-categories');
      if (cached is List) {
        try {
          return Right(cached
              .map((item) => FilterCategoryModelMapper.fromMap(
                  Map<String, dynamic>.from(item as Map)))
              .toList());
        } catch (_) {}
      }
      return Left(AppFailure(
          'No locally synced filter categories. Run Sync assets in Configuration.'));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "filter_categories",
          "skip": 0,
          "limit": 100,
          "filter": {},
          "sort": {},
          "distinct": true,
          "distinct_on": "filter_category_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "filters"}
          ]
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result =
          data.map((e) => FilterCategoryModelMapper.fromMap(e)).toList();

      await _writeCatalogCache(
        'filter-categories',
        result.map((category) => category.toMap()).toList(),
      );

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<FilterModel>>> getFilters(
    int categoryId, {
    bool forceRefresh = false,
  }) async {
    final cacheKey = 'filters/category-$categoryId';
    if (!forceRefresh) {
      final cached = await _readCatalogCache(cacheKey);
      if (cached is List) {
        try {
          return Right(cached
              .map((item) => FilterModelMapper.fromMap(
                  Map<String, dynamic>.from(item as Map)))
              .toList());
        } catch (_) {}
      }
      return Left(AppFailure(
          'No locally synced filters for this category. Run Sync assets in Configuration.'));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "filters",
          "skip": 0,
          "limit": 100,
          "filter": {
            "category_id": categoryId,
          },
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result = data.map((e) => FilterModelMapper.fromMap(e)).toList();

      await _writeCatalogCache(
        cacheKey,
        result.map((filter) => filter.toMap()).toList(),
      );

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<LayoutModel>>> getLayouts(
      {bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = await _readCatalogCache('layouts');
      if (cached is List) {
        try {
          return Right(cached
              .map((item) =>
                  LayoutModel.fromMap(Map<String, dynamic>.from(item as Map)))
              .toList());
        } catch (_) {}
      }
      return Left(AppFailure(
          'No locally synced layouts. Run Sync assets in Configuration.'));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "layouts",
          "skip": 0,
          "limit": 100,
          "filter": {},
          "sort": {},
          "distinct": true,
          "distinct_on": "layout_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "layout_background"}
          ]
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result = data.map((e) => LayoutModel.fromMap(e)).toList();

      await _writeCatalogCache(
        'layouts',
        result.map((layout) => layout.toMap()).toList(),
      );

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<AppFailure, List<BackgroundCategoryModel>>>
      getBackgroundCategories(
    int layoutId, {
    bool forceRefresh = false,
  }) async {
    final branchId = _ref.read(branchNotifierProvider)?.branchId;
    final cacheKey = 'background-categories/branch-$branchId/layout-$layoutId';
    if (!forceRefresh && branchId != null) {
      final cached = await _readCatalogCache(cacheKey);
      if (cached is List) {
        try {
          return Right(cached
              .map((item) => BackgroundCategoryModelMapper.fromMap(
                  Map<String, dynamic>.from(item as Map)))
              .toList());
        } catch (_) {}
      }
    }
    if (!forceRefresh) {
      return Left(AppFailure(
          'No locally synced background categories. Run Sync assets in Configuration.'));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    try {
      final res = await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "background_categories",
          "skip": 0,
          "limit": 100,
          "filter": {"layout_background.layout_id": layoutId},
          "sort": {},
          "distinct": true,
          "distinct_on": "background_category_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "layout_background"}
          ]
        }),
      );

      final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;

      if (res.statusCode < 200 || res.statusCode >= 300) {
        return Left(AppFailure(resBodyMap['message']));
      }

      final data = (resBodyMap['data']['data'] as List<dynamic>);
      final result =
          data.map((e) => BackgroundCategoryModelMapper.fromMap(e)).toList();

      if (branchId != null) {
        await _writeCatalogCache(
          cacheKey,
          result.map((category) => category.toMap()).toList(),
        );
      }

      return Right(result);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  Future<Either<Failure, List<LayoutBackgroundModel>>> getLayoutBackgrounds(
    int layoutId,
    int? backgroundCategoryId, {
    int skip = 0,
    int limit = backgroundPageSize,
    bool forceRefresh = false,
  }) async {
    final result = await getLayoutBackgroundPage(
      layoutId,
      backgroundCategoryId,
      skip: skip,
      limit: limit,
      forceRefresh: forceRefresh,
    );
    return result.map((page) => page.items);
  }

  Future<Either<Failure, LayoutBackgroundPage>> getLayoutBackgroundPage(
    int layoutId,
    int? backgroundCategoryId, {
    int skip = 0,
    int limit = backgroundPageSize,
    bool forceRefresh = false,
  }) async {
    final branchId = _ref.read(branchNotifierProvider)?.branchId;
    if (branchId == null ||
        branchId <= 0 ||
        layoutId <= 0 ||
        (backgroundCategoryId != null && backgroundCategoryId <= 0)) {
      return Left(
        AppFailure(
          'A valid branch and layout are required, with a positive background category when provided.',
        ),
      );
    }

    final cacheKey = _backgroundPageCacheKey(
      branchId,
      layoutId,
      backgroundCategoryId,
      skip,
      limit,
    );
    if (!forceRefresh) {
      // Hanya halaman "semua kategori" berukuran standar yang ditulis oleh Sync, jadi hanya itu yang boleh dibaca
      // langsung. Halaman per kategori / ukuran lain disusun ulang dari katalog "semua kategori" setiap kali dan TIDAK
      // disimpan: menyimpannya membuat isinya basi (background baru/terhapus tidak muncul setelah Sync berikutnya).
      final cached = backgroundCategoryId == null && limit == backgroundPageSize
          ? await _readCatalogCache(cacheKey)
          : null;
      if (cached is Map) {
        try {
          final value = Map<String, dynamic>.from(cached);
          final items = (value['items'] as List)
              .map((item) => LayoutBackgroundModelMapper.fromMap(
                  Map<String, dynamic>.from(item as Map)))
              .toList();
          return Right(LayoutBackgroundPage(
            items: items,
            totalCount: value['totalCount'] as int?,
            totalPages: value['totalPages'] as int?,
          ));
        } catch (_) {}
      }

      final allBackgrounds =
          await _readCachedBackgroundCatalog(branchId, layoutId);
      if (allBackgrounds != null) {
        final filtered = backgroundCategoryId == null
            ? allBackgrounds
            : allBackgrounds
                .where(
                    (item) => item.backgroundCategoryId == backgroundCategoryId)
                .toList();
        final items = filtered.skip(skip).take(limit).toList();
        final page = LayoutBackgroundPage(
          items: items,
          totalCount: filtered.length,
          totalPages: filtered.isEmpty ? 0 : (filtered.length / limit).ceil(),
        );
        return Right(page);
      }
      return Left(AppFailure(
          'No locally synced backgrounds. Run Sync assets in Configuration.'));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);
    final queryParameters = <String, String>{
      'branch_id': '$branchId',
      'layout_id': '$layoutId',
      'skip': '$skip',
      'limit': '$limit',
    };
    if (backgroundCategoryId != null) {
      queryParameters['background_category_id'] = '$backgroundCategoryId';
    }

    final Either<Failure, LayoutBackgroundPage> result = await handleHttp(
      request: () async => await appHttp.get(
        Uri.parse('${env.bffApiUrl}/configuration/layout/background').replace(
          queryParameters: queryParameters,
        ),
        headers: {'Content-Type': 'application/json', ...headers},
      ),
      validate: (res) {
        if (res.statusCode == 404) {
          return const Right(LayoutBackgroundPage(items: [], totalCount: 0));
        }
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final responseData = resBodyMap['data'];
        final data = responseData is Map
            ? Map<String, dynamic>.from(responseData)
            : <String, dynamic>{};
        final rawItems = data['data'] as List<dynamic>;
        final items = rawItems
            .map((e) => LayoutBackgroundModelMapper.fromMap(e))
            .toList();
        final pagination = [
          data['pagination'],
          data['meta'],
          resBodyMap['pagination'],
          resBodyMap['meta'],
          data,
          resBodyMap,
        ].whereType<Map>();

        int? readValue(Iterable<String> keys) {
          for (final source in pagination) {
            for (final key in keys) {
              final value = source[key];
              if (value is num) return value.toInt();
              if (value is String) {
                final parsed = int.tryParse(value);
                if (parsed != null) return parsed;
              }
            }
          }
          return null;
        }

        return LayoutBackgroundPage(
          items: items,
          totalCount: readValue([
            'total',
            'total_count',
            'totalCount',
            'total_items',
            'totalItems',
            'total_records',
            'totalRecords',
          ]),
          totalPages: readValue([
            'total_pages',
            'totalPages',
            'last_page',
            'lastPage',
            'page_count',
            'pageCount',
          ]),
        );
      },
    );
    await result.match(
      (_) async {},
      (page) async => await _writeCatalogCache(cacheKey, {
        'items': page.items.map((item) => item.toMap()).toList(),
        'totalCount': page.totalCount,
        'totalPages': page.totalPages,
      }),
    );
    return result;
  }

  Future<Either<Failure, List<StickerCategoryModel>>> getStickerCategories(
      {bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cached = await _readCatalogCache('sticker-categories');
      if (cached is List) {
        try {
          return Right(cached
              .map((item) => StickerCategoryModelMapper.fromMap(
                  Map<String, dynamic>.from(item as Map)))
              .toList());
        } catch (_) {}
      }
      return Left(AppFailure(
          'No locally synced sticker categories. Run Sync assets in Configuration.'));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    final Either<Failure, List<StickerCategoryModel>> result = await handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: jsonEncode({
          "table_name": "sticker_categories",
          "skip": 0,
          "limit": 100,
          "filter": {},
          "sort": {},
          "distinct": true,
          "distinct_on": "sticker_category_id",
          "include_relations": true,
          "relation_properties": [
            {"table": "stickers"}
          ]
        }),
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data']['data'] as List<dynamic>);
        final result =
            data.map((e) => StickerCategoryModelMapper.fromMap(e)).toList();
        return result;
      },
    );
    await result.match(
      (_) async {},
      (categories) async => await _writeCatalogCache(
        'sticker-categories',
        categories.map((category) => category.toMap()).toList(),
      ),
    );
    return result;
  }

  Future<Either<Failure, List<StickerModel>>> getStickers(
    int? categoryId, {
    int skip = 0,
    int limit = stickerPageSize,
  }) async {
    final result = await getStickerPage(
      categoryId,
      skip: skip,
      limit: limit,
    );
    return result.map((page) => page.items);
  }

  Future<Either<Failure, StickerPage>> getStickerPage(
    int? categoryId, {
    int skip = 0,
    int limit = stickerPageSize,
    bool forceRefresh = false,
  }) async {
    final cacheKey = 'stickers/category-${categoryId ?? "all"}/$skip-$limit';
    if (!forceRefresh) {
      final cached = await _readCatalogCache(cacheKey);
      if (cached is Map) {
        try {
          final value = Map<String, dynamic>.from(cached);
          final items = (value['items'] as List)
              .map((item) => StickerModelMapper.fromMap(
                  Map<String, dynamic>.from(item as Map)))
              .toList();
          return Right(StickerPage(
            items: items,
            totalCount: value['totalCount'] as int?,
            totalPages: value['totalPages'] as int?,
          ));
        } catch (_) {}
      }
      return Left(AppFailure(
          'No locally synced stickers. Run Sync assets in Configuration.'));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    final Either<Failure, StickerPage> result = await handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: jsonEncode({
          "table_name": "stickers",
          "skip": skip,
          "limit": limit,
          "filter": {"category_id": categoryId}
        }),
      ),
      validate: (res) {
        if (res.statusCode == 404) {
          return const Right(StickerPage(items: [], totalCount: 0));
        }
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final responseData = resBodyMap['data'];
        final data = responseData is Map
            ? Map<String, dynamic>.from(responseData)
            : <String, dynamic>{};
        final rawItems = data['data'] as List<dynamic>;
        final items =
            rawItems.map((e) => StickerModelMapper.fromMap(e)).toList();
        final pagination = [
          data['pagination'],
          data['meta'],
          resBodyMap['pagination'],
          resBodyMap['meta'],
          data,
          resBodyMap,
        ].whereType<Map>();

        int? readValue(Iterable<String> keys) {
          for (final source in pagination) {
            for (final key in keys) {
              final value = source[key];
              if (value is num) return value.toInt();
              if (value is String) {
                final parsed = int.tryParse(value);
                if (parsed != null) return parsed;
              }
            }
          }
          return null;
        }

        return StickerPage(
          items: items,
          totalCount: readValue([
            'total',
            'total_count',
            'totalCount',
            'total_items',
            'totalItems',
            'total_records',
            'totalRecords',
          ]),
          totalPages: readValue([
            'total_pages',
            'totalPages',
            'last_page',
            'lastPage',
            'page_count',
            'pageCount',
          ]),
        );
      },
    );
    await result.match(
      (_) async {},
      (page) async => await _writeCatalogCache(cacheKey, {
        'items': page.items.map((item) => item.toMap()).toList(),
        'totalCount': page.totalCount,
        'totalPages': page.totalPages,
      }),
    );
    return result;
  }
}
