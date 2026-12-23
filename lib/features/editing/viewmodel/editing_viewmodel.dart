import 'dart:async';
import 'dart:ui' as ui;

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show BuildContext, GlobalKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/photos_folder.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/utils/app_event_reporter.dart';
import 'package:papyrusphotobox/core/utils/lut_processing.dart';
import 'package:papyrusphotobox/core/utils/native_image_prepare.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/features/camera/repositories/dedicated_camera_repository.dart';
import 'package:papyrusphotobox/features/editing/model/background_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/canvas_upload_and_submission_response_model.dart';
import 'package:papyrusphotobox/features/editing/model/editing_page_model.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/filter_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/model/photos_submit_request_model.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_category_model.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_model.dart';
import 'package:papyrusphotobox/features/editing/model/submitted_photo_model.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/canvas_export.dart';
import 'package:papyrusphotobox/features/editing/repositories/cloud_photo_repository.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/cloud_capture_upload.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'editing_viewmodel.g.dart';

/// Mobile platform will always have access to all pages.
/// Desktop platform will have access to pages based on service type.
@riverpod
List<EditingPageModel> getEditingPageSequence(Ref ref) {
  final servicePage = ref
      .watch(deviceConfigurationsNotifierProvider.select((v) => v.serviceType));

  final pageSequence = [
    EditingPageModel(
      pageName: 'Pilih Foto',
      path: AppPaths.choosePhotos.path,
      enabled: true,
    ),
    // Filter, layout, background, dan stiker kini satu halaman (EditStudioPage) dengan tab.
    EditingPageModel(
      pageName: 'Edit',
      path: AppPaths.editStudio.path,
      enabled: isCustomerPlatform ||
          (servicePage?.filterPageActive ?? false) ||
          (servicePage?.layoutPageActive ?? false) ||
          (servicePage?.backgroundPageActive ?? false) ||
          (servicePage?.stickerPageActive ?? false),
    ),
    EditingPageModel(
      pageName: 'Cek & Simpan',
      path: AppPaths.review.path,
      enabled: true,
    ),
  ];

  return pageSequence;
}

@riverpod
Future<List<FilterCategoryModel>> getFilterCategories(Ref ref) async {
  final res = await ref.watch(editingRepositoryProvider).getFilterCategories();

  return switch (res) {
    Left(value: final l) => throw l.message,
    Right(value: final r) => r,
  };
}

@Riverpod(keepAlive: true)
Future<List<FilterModel>> getFilters(Ref ref, int categoryId) async {
  final res = await ref.watch(editingRepositoryProvider).getFilters(categoryId);

  return switch (res) {
    Left(value: final l) => throw l.message,
    Right(value: final r) => r,
  };
}

// TODO: Move fetching to repository
@Riverpod(keepAlive: true)
Future<Uint8List?> getDocument(Ref ref, String? objectPath) async {
  if (objectPath == null) return null;

  final cachedDocument = await getDocumentFromCache(objectPath);
  if (cachedDocument != null) {
    debugPrint('[doc] cache hit ${cachedDocument.length} byte');
    return cachedDocument;
  }

  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  if (branchId == null) {
    debugPrint('[doc] cache miss: branch belum aktif untuk $objectPath');
    return null;
  }

  final env = ref.read(configurationsNotifierProvider).environment;
  final headers = await ref.read(requiredHttpHeadersProvider.future);

  final res = await appHttp.get(
    Uri.parse('${env.bffApiUrl}/document').replace(
      queryParameters: {
        'branch_id': '$branchId',
        'objectPath': objectPath,
      },
    ),
    headers: {'accept': '*/*', ...headers},
  );

  debugPrint(
      '[doc] HTTP ${res.statusCode} ${res.bodyBytes.length} byte untuk $objectPath');
  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw StateError(
      'Failed to load document (HTTP ${res.statusCode}): ${res.body}',
    );
  }

  final result = res.bodyBytes;
  await saveDocumentToCache(objectPath, result);

  return result;
}

@Riverpod(keepAlive: true)
Future<List<Uint8List>> getPhotosWithFilterApplied(
  Ref ref, {
  required Uint8List lutBytes,
  required List<Uint8List> imageBytesList,
}) async {
  return applyLutToPhotos(lutBytes: lutBytes, imageBytesList: imageBytesList);
}

/// Menerapkan LUT ke semua foto memakai hingga 2 isolate sekaligus (foto dibagi bergantian), keluaran JPEG.
/// Dua isolate memakai ±2 inti CPU tanpa membuat memori tab melonjak (tiap isolate men-decode satu foto resolusi
/// penuh pada satu waktu). Urutan hasil sama dengan urutan [imageBytesList].
Future<List<Uint8List>> applyLutToPhotos({
  required Uint8List lutBytes,
  required List<Uint8List> imageBytesList,
}) async {
  final count = imageBytesList.length;
  if (count == 0) return const [];

  final workers = count < 2 ? count : 2;
  final buckets = List.generate(workers, (_) => <int>[]);
  for (var i = 0; i < count; i++) {
    buckets[i % workers].add(i);
  }

  final results = List<Uint8List?>.filled(count, null);
  await Future.wait(buckets.map((indexes) async {
    final filtered = await compute(_applyLutToImagesIsolate, {
      'lutBytes': lutBytes,
      'imageBytesList': [for (final i in indexes) imageBytesList[i]],
      // Keep filter processing responsive on high-resolution camera originals.
      'maxDimension': 1400,
      'format': 'jpg',
    });
    for (var k = 0; k < indexes.length; k++) {
      results[indexes[k]] = filtered[k];
    }
  }));

  return [for (final r in results) r!];
}

@riverpod
Future<List<LayoutModel>> getLayouts(Ref ref) async {
  final branchId =
      ref.watch(branchNotifierProvider.select((branch) => branch?.branchId));
  final res = await ref.watch(editingRepositoryProvider).getLayouts();

  final layouts = switch (res) {
    Left(value: final l) => throw l.message,
    Right(value: final r) => r,
  };

  if (branchId == null) return layouts;

  final repository = ref.watch(editingRepositoryProvider);
  final layoutsWithBackgrounds = await Future.wait(
    layouts.map((layout) async {
      final result = await repository.getLayoutBackgrounds(
        layout.layoutId,
        null,
        limit: 1,
      );
      return switch (result) {
        Left(value: final failure) => throw failure,
        Right(value: final backgrounds) =>
          backgrounds.isNotEmpty ? layout : null,
      };
    }),
  );

  return layoutsWithBackgrounds.whereType<LayoutModel>().toList();
}

@riverpod
Future<List<BackgroundCategoryModel>> getBackgroundCategories(
  Ref ref,
  int? layoutId,
) async {
  final branchId =
      ref.watch(branchNotifierProvider.select((branch) => branch?.branchId));
  if (layoutId == null || branchId == null) return [];

  final repository = ref.watch(editingRepositoryProvider);
  final res = await repository.getBackgroundCategories(layoutId);

  final categories = switch (res) {
    Left(value: final l) => throw l.message,
    Right(value: final r) => r,
  };

  final categoriesWithBranchBackgrounds = await Future.wait(
    categories.map((category) async {
      final result = await repository.getLayoutBackgrounds(
        layoutId,
        category.backgroundCategoryId,
        limit: 1,
      );
      return switch (result) {
        Left(value: final failure) => throw failure,
        Right(value: final backgrounds) =>
          backgrounds.isNotEmpty ? category : null,
      };
    }),
  );

  return categoriesWithBranchBackgrounds
      .whereType<BackgroundCategoryModel>()
      .toList();
}

@riverpod
Future<List<LayoutBackgroundModel>> getLayoutBackgrounds(
  Ref ref,
  int layoutId,
  int? backgroundCategoryId,
) async {
  final res = await ref
      .watch(editingRepositoryProvider)
      .getLayoutBackgrounds(layoutId, backgroundCategoryId);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<List<StickerCategoryModel>> getStickerCategories(Ref ref) async {
  final res = await ref.watch(editingRepositoryProvider).getStickerCategories();
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<List<StickerModel>> getStickers(Ref ref, int? categoryId) async {
  final res =
      await ref.watch(editingRepositoryProvider).getStickers(categoryId);
  return res.fold((l) => throw l, (r) => r);
}

@Riverpod(keepAlive: true)
GlobalKey getGlobalKey(Ref ref, String value) => GlobalKey();

@Riverpod(keepAlive: true)
class EditingViewmodel extends _$EditingViewmodel {
  final _oneSecond = Env.APP_ENV == 'development'
      ? const Duration(milliseconds: 500)
      : const Duration(seconds: 1);

  Timer? _sessionTimer;
  int _currentSessionTimerSeconds = 0;

  /// Foto kerja pemfilteran (RGBA <= 1200 px) per jalur file. Dibuat sekali per sesi supaya setiap
  /// tap filter tidak men-decode ulang foto resolusi penuh — penyebab utama filter lambat di tab.
  /// Panjang byte sumber disimpan untuk berjaga-jaga bila foto dengan jalur sama berganti isi.
  final Map<String, _PreparedPhotoEntry> _preparedPhotosByPath = {};
  final Map<String, Future<PreparedPhoto>> _pendingPrepareByKey = {};
  final List<_PrepareRequest> _prepareQueue = [];
  int _prepareActive = 0;
  int _prepareGeneration = 0;

  /// LUT yang diurai di isolate terpisah, sekali per berkas filter: per URL (kunci stabil untuk
  /// prefetch/tap) dan per instans byte (pemanggil lama/tes tanpa URL).
  final Map<String, Future<ParsedLut>> _parsedLutByKey = {};
  final Map<Uint8List, Future<ParsedLut>> _parsedLutByBytes = {};
  final Set<String> _prefetchLutUrls = {};
  Future<void> _lutPrefetchQueue = Future<void>.value();

  /// True bila slot foto kanvas diisi otomatis dari foto terpilih (alur baru: latar menentukan layout,
  /// pelanggan tidak menata foto manual). Selama true, foto kanvas disegarkan saat pilihan/filter berubah.
  bool _autoPlacedPhotos = false;

  /// Indeks foto terpilih (urutan `selectedPhotos`) yang mengisi tiap slot kanvas: kunci
  /// `kanvas:zIndexSlot`. Menjaga tukar posisi foto buatan pelanggan tetap bertahan saat filter
  /// atau pilihan berganti (reflow memakai sumber yang sama).
  final Map<String, int> _slotPhotoSource = {};

  String _slotSourceKey(int canvasIndex, int photoIndex) =>
      '$canvasIndex:$photoIndex';

  final _initialState = const EditingViewmodelStateModel(
    sessionTimerSeconds: 0,
    additionalSessionTimerSeconds: 0,
    freeAdditionalSessionTimerSeconds: 60,
    remainingSessionSeconds: 0,
    capturedPhotos: [],
    selectedPhotoIndexes: [],
    selectedFilter: null,
    filteredSelectedPhotos: null,
    cachedFilteredSelectedPhotos: {},
    canvases: [],
    ui: UiModel(),
  );

  @override
  EditingViewmodelStateModel build() {
    ref.onDispose(() {
      _sessionTimer?.cancel();
      _resetPreparation();
    });

    return _initialState.copyWith(
      ui: _initialState.ui.copyWith(
        // Means no filter selected (stock)
        selectedFilterId: -1,
      ),
    );
  }

  void startFilterCategoriesListener() {
    _prefetchWorkingPhotos();
    ref.listen(
      getFilterCategoriesProvider,
      (_, filterCategories) {
        final firstFilterCategoryId =
            filterCategories.valueOrNull?.firstOrNull?.filterCategoryId;

        // Sets the first filter category as default
        ref
            .read(editingViewmodelProvider.notifier)
            .setUiSelectedFilterCategoryId(firstFilterCategoryId);
      },
    );
  }

  /// Menyiapkan foto kerja di latar belakang begitu tab filter dibuka, supaya tap filter pertama
  /// tidak menunggu decode foto resolusi penuh. Gagal = tidak fatal: applyFilter menyiapkan ulang.
  void _prefetchWorkingPhotos() {
    final photos = state.selectedPhotos;
    if (photos.isEmpty) return;
    unawaited(
      _ensurePreparedPhotos(photos).then(
        (_) => debugPrint('[filter] foto kerja siap di latar belakang'),
        onError: (Object error) =>
            debugPrint('[filter] prefetch foto kerja gagal: $error'),
      ),
    );
  }

  void startLayoutsListener() {
    ref.listen(
      getLayoutsProvider,
      (_, layouts) async {
        // if (layouts.valueOrNull == null || layouts.valueOrNull!.isEmpty) return;

        final firstLayout = layouts.valueOrNull?.firstOrNull;
        if (firstLayout == null) return;

        final canvasCount = ref.read(photoboothWorkflowViewmodelProvider
            .select((v) => v.transaction.serviceSettings.editablePhotos));

        // Sets the first layout as default for all canvases
        setCanvases(List.generate(
          canvasCount,
          (index) => CanvasModel(
            id: 'canvas-$index',
            photos: {},
            layout: firstLayout,
            background: null,
            stickers: [],
          ),
        ));
      },
    );
  }

  void startBackgroundCategoriesListener() {
    final selectedCanvasIndex = state.ui.selectedCanvasIndex;
    final selectedCanvas = state.canvases[selectedCanvasIndex];

    // TODO: test with multi-canvas scenario
    print(
        '[startBackgroundCategoriesListener] selectedCanvas.layout: ${selectedCanvas.layout.layoutId}');

    ref.listen(
      getBackgroundCategoriesProvider(selectedCanvas.layout.layoutId),
      (_, backgroundCategories) {
        final categories = backgroundCategories.valueOrNull;
        if (categories == null || categories.isEmpty) return;
        if (categories.any((category) =>
            category.backgroundCategoryId ==
            state.ui.selectedBackgroundCategoryId)) {
          return;
        }

        ref
            .read(editingViewmodelProvider.notifier)
            .setUiSelectedBackgroundCategoryId(
                categories.first.backgroundCategoryId);
      },
      fireImmediately: true,
    );
  }

  void startStickerCategoriesListener() {
    ref.listen(
      getStickerCategoriesProvider,
      (_, stickerCategories) {
        final categories = stickerCategories.valueOrNull;
        if (categories == null || categories.isEmpty) return;
        if (categories.any((category) =>
            category.stickerCategoryId == state.ui.selectedStickerCategoryId)) {
          return;
        }

        ref
            .read(editingViewmodelProvider.notifier)
            .setUiSelectedStickerCategoryId(categories.first.stickerCategoryId);
      },
      fireImmediately: true,
    );
  }

  void setupSession(TransactionModel transaction) {
    final serviceSettings = transaction.serviceSettings;
    state = state.copyWith(
      sessionTimerSeconds: serviceSettings.editDuration,
      remainingSessionSeconds: serviceSettings.editDuration,
    );
  }

  void startSessionTimer([int? overrideSessionTimerSeconds]) {
    if (_sessionTimer?.isActive ?? false) {
      _sessionTimer?.cancel();
    }

    _currentSessionTimerSeconds =
        overrideSessionTimerSeconds ?? state.sessionTimerSeconds;
    state = state.copyWith(
      remainingSessionSeconds: _currentSessionTimerSeconds,
      additionalSessionTimerSeconds: overrideSessionTimerSeconds,
    );

    _sessionTimer = Timer.periodic(_oneSecond, (timer) {
      _currentSessionTimerSeconds--;
      state = state.copyWith(
        remainingSessionSeconds: _currentSessionTimerSeconds,
      );

      if (_currentSessionTimerSeconds <= 0) {
        endSession();
      }
    });
  }

  void startSessionTimerWithFreeTimerExtension() {
    startSessionTimer(state.freeAdditionalSessionTimerSeconds);
    state = state.copyWith(freeAdditionalSessionTimerSeconds: 0);
  }

  void endSession() {
    _sessionTimer?.cancel();
    state = state.copyWith(remainingSessionSeconds: 0);
  }

  void addCapturedPhotos(List<PhotoFileModel> photos) {
    // Foto sesi berganti: foto kerja & LUT lama tidak berlaku lagi.
    _resetPreparation();
    _resetFilterCaches();
    _autoPlacedPhotos = false;
    _slotPhotoSource.clear();
    state = _withFilterReset(state.copyWith(capturedPhotos: [...photos]));
  }

  void addSelectedPhotoIndex(int index) {
    final next = _withFilterReset(state.copyWith(
      selectedPhotoIndexes: [...state.selectedPhotoIndexes, index],
    ));
    state = _autoPlacedPhotos ? _withAutoPlacedPhotos(next) : next;
    // Siapkan foto kerja di latar belakang selagi pelanggan masih memilih foto.
    _prefetchWorkingPhotos();
  }

  void removeSelectedPhotoIndex(int index) {
    final next = _withFilterReset(state.copyWith(
      selectedPhotoIndexes: state.selectedPhotoIndexes
          .where((element) => element != index)
          .toList(),
    ));
    state = _autoPlacedPhotos ? _withAutoPlacedPhotos(next) : next;
    _prefetchWorkingPhotos();
  }

  /// Hasil filter (dan cache-nya) dihitung dari kumpulan foto terpilih saat itu. Bila foto terpilih berubah (mis. 5 foto
  /// lalu kembali dan menambah 1 menjadi 6), hasil lama basi: cache per filter akan mengembalikan 5 foto lama. Maka semua
  /// hasil filter dibuang dan tampilan kembali ke foto asli; filter dipilih ulang untuk foto yang baru.
  EditingViewmodelStateModel _withFilterReset(EditingViewmodelStateModel next) {
    return next.copyWith(
      selectedFilter: null,
      filteredSelectedPhotos: null,
      cachedFilteredSelectedPhotos: const {},
      ui: next.ui.copyWith(selectedFilterId: -1),
    );
  }

  Future<void> applyFilter(Uint8List? filter, {String? lutKey}) async {
    if (filter == null) {
      final next = state.copyWith(
        selectedFilter: _initialState.selectedFilter,
        filteredSelectedPhotos: _initialState.filteredSelectedPhotos,
      );
      state = _autoPlacedPhotos
          ? _withAutoPlacedPhotos(next, preserveMapping: true)
          : next;
      return;
    }

    final stopwatch = Stopwatch()..start();

    if (state.cachedFilteredSelectedPhotos.containsKey(filter)) {
      final next = state.copyWith(
        selectedFilter: filter,
        filteredSelectedPhotos: state.cachedFilteredSelectedPhotos[filter],
      );
      state = _autoPlacedPhotos
          ? _withAutoPlacedPhotos(next, preserveMapping: true)
          : next;
      stopwatch.stop();
      debugPrint(
          'applyFilter took ${stopwatch.elapsedMilliseconds}ms (cached)');
      return;
    }

    if (state.filteredSelectedPhotos == null) {
      state = state.copyWith(filteredSelectedPhotos: [...state.selectedPhotos]);
    }

    final selectedPhotos = state.selectedPhotos;
    // Tap filter: LUT (diurai di isolate, diprefetch per kategori) dan persiapan foto kerja
    // (sekali per sesi, diprefetch sedini mungkin) berjalan paralel. Penerapan LUT + encode BMP
    // berjalan di isolate tanpa decode ulang foto resolusi penuh dan tanpa encoder JPEG pure-Dart.
    final prepStopwatch = Stopwatch()..start();
    int? prepReadyMs;
    int? lutReadyMs;
    final parsedLutFuture = _parsedLutFuture(filter, lutKey).then((value) {
      lutReadyMs ??= prepStopwatch.elapsedMilliseconds;
      return value;
    });
    final preparedFuture = _ensurePreparedPhotos(selectedPhotos).then((value) {
      prepReadyMs ??= prepStopwatch.elapsedMilliseconds;
      return value;
    });
    final (preparedPhotos, parsedLut) =
        await (preparedFuture, parsedLutFuture).wait;
    final prepMs = prepStopwatch.elapsedMilliseconds;

    final applyStopwatch = Stopwatch()..start();
    final filteredPhotoBytes = await _applyParsedLutToPreparedPhotos(
      lut: parsedLut,
      prepared: preparedPhotos,
    );
    applyStopwatch.stop();
    var next = state.copyWith(
      selectedFilter: filter,
      filteredSelectedPhotos: filteredPhotoBytes
          .mapIndexed((i, e) => PhotoFileModel(
                filePath: selectedPhotos[i].filePath,
                fileBytes: e,
              ))
          .toList(),
    );

    // Hasil berupa BMP (lossless, ±3-4 MB/foto) jadi cache dibatasi 2 filter terakhir saja;
    // hasil penuh tiap filter besar dan tablet tidak boleh kehabisan memori.
    final cache = {
      ...next.cachedFilteredSelectedPhotos,
      filter: next.filteredSelectedPhotos!,
    };
    while (cache.length > 2) {
      cache.remove(cache.keys.first);
    }
    next = next.copyWith(cachedFilteredSelectedPhotos: cache);
    state = _autoPlacedPhotos
        ? _withAutoPlacedPhotos(next, preserveMapping: true)
        : next;

    stopwatch.stop();
    final totalMs = stopwatch.elapsedMilliseconds;
    final applyMs = applyStopwatch.elapsedMilliseconds;
    debugPrint(
      'applyFilter took ${totalMs}ms '
      '(prep=${prepReadyMs}ms lut=${lutReadyMs}ms wait=${prepMs}ms apply=${applyMs}ms)',
    );
    if (totalMs >= 300) {
      appEventReporter?.reportEvent(
        type: 'filter_perf',
        message: 'total=${totalMs}ms prep=${prepReadyMs}ms '
            'lut=${lutReadyMs}ms apply=${applyMs}ms '
            'photos=${selectedPhotos.length}',
      );
    }
  }

  Future<ParsedLut> _parsedLutFuture(Uint8List bytes, String? cacheKey) {
    if (cacheKey != null && cacheKey.isNotEmpty) {
      final existing = _parsedLutByKey[cacheKey];
      if (existing != null) return existing;
      final future = compute(parseLut, bytes);
      _parsedLutByKey[cacheKey] = future;
      future.then((_) {}, onError: (Object error, StackTrace stack) {
        if (identical(_parsedLutByKey[cacheKey], future)) {
          _parsedLutByKey.remove(cacheKey);
        }
      });
      return future;
    }

    final existing = _parsedLutByBytes[bytes];
    if (existing != null) return existing;
    final future = compute(parseLut, bytes);
    _parsedLutByBytes[bytes] = future;
    future.then((_) {}, onError: (Object error, StackTrace stack) {
      if (identical(_parsedLutByBytes[bytes], future)) {
        _parsedLutByBytes.remove(bytes);
      }
    });
    return future;
  }

  /// Menjadwalkan pembacaan + penguraian LUT filter yang sedang terlihat (maks 8 per kategori,
  /// total 24) di latar belakang, supaya tap filter pertama tidak menunggu parsing teks/PNG LUT.
  void prefetchFilterLuts(Iterable<FilterModel> filters) {
    for (final filter in filters.take(8)) {
      final url = filter.fileUrl;
      if (url.isEmpty) continue;
      if (_prefetchLutUrls.length >= 24) break;
      if (!_prefetchLutUrls.add(url)) continue;
      _lutPrefetchQueue = _lutPrefetchQueue.then((_) async {
        try {
          final bytes = await ref.read(getDocumentProvider(url).future);
          if (bytes == null || bytes.isEmpty) {
            _prefetchLutUrls.remove(url);
            return;
          }
          await _parsedLutFuture(bytes, url);
        } catch (error) {
          _prefetchLutUrls.remove(url);
          debugPrint('[filter] prefetch LUT gagal $url: $error');
        }
      });
    }
  }

  void _resetFilterCaches() {
    _parsedLutByKey.clear();
    _parsedLutByBytes.clear();
    _prefetchLutUrls.clear();
    _lutPrefetchQueue = Future<void>.value();
  }

  void _resetPreparation() {
    _preparedPhotosByPath.clear();
    _pendingPrepareByKey.clear();
    _prepareGeneration++;
    for (final request in _prepareQueue) {
      if (!request.completer.isCompleted) {
        request.completer.completeError(StateError('Sesi foto berganti'));
      }
    }
    _prepareQueue.clear();
  }

  /// Menyiapkan foto kerja untuk [photos] (sekali per foto per sesi; dipakai ulang antar filter).
  /// Persiapan yang sama (mis. prefetch saat pilih foto + tap filter) memakai Future bersama,
  /// jadi foto resolusi penuh tidak di-decode dua kali.
  Future<List<PreparedPhoto>> _ensurePreparedPhotos(
    List<PhotoFileModel> photos,
  ) async {
    if (photos.isEmpty) return const [];
    return Future.wait([
      for (final photo in photos) _preparePhotoShared(photo),
    ]);
  }

  Future<PreparedPhoto> _preparePhotoShared(PhotoFileModel photo) {
    final cached = _preparedPhotosByPath[photo.filePath];
    if (cached != null && cached.sourceByteLength == photo.fileBytes.length) {
      return Future.value(cached.photo);
    }
    final key = '${photo.filePath}|${photo.fileBytes.length}';
    final pending = _pendingPrepareByKey[key];
    if (pending != null) return pending;

    final completer = Completer<PreparedPhoto>();
    final future = completer.future;
    _pendingPrepareByKey[key] = future;
    _prepareQueue.add(_PrepareRequest(
      key: key,
      photo: photo,
      completer: completer,
      generation: _prepareGeneration,
    ));
    _schedulePrepareQueue();
    return future;
  }

  /// Menjalankan paling banyak 3 persiapan foto sekaligus (batas memori); decode/resize memakai
  /// codec native Flutter di `preparePhotoWithEngine` agar foto 12MP selesai dalam milidetik,
  /// bukan belasan detik seperti decoder pure-Dart.
  void _schedulePrepareQueue() {
    while (_prepareActive < 3 && _prepareQueue.isNotEmpty) {
      final request = _prepareQueue.removeAt(0);
      _prepareActive++;
      unawaited(_runPrepareRequest(request).whenComplete(() {
        _prepareActive--;
        if (_prepareQueue.isNotEmpty) _schedulePrepareQueue();
      }));
    }
  }

  Future<void> _runPrepareRequest(_PrepareRequest request) async {
    try {
      final bytes = request.photo.fileBytes;
      PreparedPhoto? prepared = await preparePhotoWithEngine(
        bytes,
        maxDimension: kFilterWorkingDimension,
      );
      if (prepared == null) {
        // Fallback pure-Dart (mis. format gambar yang tidak didukung codec engine).
        final result = await compute(preparePhotosForFiltering, {
          'imageBytesList': [bytes],
          'maxDimension': kFilterWorkingDimension,
        });
        prepared = result.isEmpty ? null : result.first;
      }
      if (prepared == null) {
        throw StateError('Foto tidak bisa didecode.');
      }
      if (request.generation == _prepareGeneration) {
        _pendingPrepareByKey.remove(request.key);
        _preparedPhotosByPath[request.photo.filePath] = _PreparedPhotoEntry(
          photo: prepared,
          sourceByteLength: bytes.length,
        );
      }
      if (!request.completer.isCompleted) {
        request.completer.complete(prepared);
      }
    } catch (error, stack) {
      if (request.generation == _prepareGeneration) {
        _pendingPrepareByKey.remove(request.key);
      }
      if (!request.completer.isCompleted) {
        request.completer.completeError(error, stack);
      }
    }
  }

  /// Menerapkan LUT pada foto kerja dengan keluaran BMP lossless, paralel per foto: tanpa decode
  /// resolusi penuh, tanpa pengubahan ukuran, dan tanpa encoder JPEG pure-Dart (penyebab lambat).
  Future<List<Uint8List>> _applyParsedLutToPreparedPhotos({
    required ParsedLut lut,
    required List<PreparedPhoto> prepared,
  }) async {
    return _mapChunks(
      prepared,
      maxWorkers: 4,
      task: (chunk) => compute(applyLutToPreparedPhotos, {
        'lutSize': lut.size,
        'lutValues': lut.values,
        'preparedList': chunk,
        'format': 'bmp',
      }),
    );
  }

  void setCanvases(List<CanvasModel> canvases) {
    state = state.copyWith(
      canvases: canvases,
    );
  }

  void setCanvasLayout(int canvasIndex, LayoutModel layout) {
    state = state.copyWith(
      canvases: state.canvases.mapIndexed((i, c) {
        if (i == canvasIndex) {
          return c.copyWith(
            // Resets background on layout change
            background:
                c.layout.layoutId == layout.layoutId ? c.background : null,
            layout: layout,
          );
        }
        return c;
      }).toList(),
    );
  }

  void setCanvasPhoto(int canvasIndex, CanvasPhotoModel photo) {
    state = state.copyWith(
      canvases: state.canvases.mapIndexed((i, c) {
        if (i == canvasIndex) {
          return c.copyWith(
            photos: {
              ...c.photos,
              photo.id: photo,
            },
          );
        }
        return c;
      }).toList(),
    );
  }

  /// Mengeluarkan foto dari slot [photoIndex] pada kanvas [canvasIndex] (slot kembali kosong). Bila slot itu sedang
  /// dipilih untuk diatur (skala/rotasi), pilihannya dilepas juga; slot lain yang sedang dipilih tidak terpengaruh.
  void removeCanvasPhoto(int canvasIndex, int photoIndex) {
    if (canvasIndex < 0 || canvasIndex >= state.canvases.length) return;

    final selected = state.ui.selectedCanvasPhoto;
    final clearSelection = selected != null &&
        selected.canvasIndex == canvasIndex &&
        selected.photoIndex == photoIndex;
    state = state.copyWith(
      canvases: state.canvases.mapIndexed((i, canvas) {
        if (i != canvasIndex || !canvas.photos.containsKey(photoIndex)) {
          return canvas;
        }
        return canvas.copyWith(photos: {...canvas.photos}..remove(photoIndex));
      }).toList(),
      ui: clearSelection
          ? state.ui.copyWith(selectedCanvasPhoto: null)
          : state.ui,
    );
  }

  Future<void> setCanvasBackground(
    int canvasIndex,
    LayoutBackgroundModel background,
  ) async {
    final backgroundByte = await ref.read(
      getDocumentProvider(background.imageUrl).future,
    );

    if (backgroundByte == null) return;

    state = state.copyWith(
      canvases: state.canvases.mapIndexed((i, c) {
        if (i == canvasIndex) {
          return c.copyWith(
            background: CanvasBackgroundModel(
              layoutBackground: background,
              imageByte: backgroundByte,
            ),
          );
        }
        return c;
      }).toList(),
    );
  }

  /// Menerapkan latar yang sekaligus menentukan layout kanvas (pelanggan tidak memilih layout
  /// terpisah). Layout baru mengganti template slot dan mengisi foto terpilih ke slot secara
  /// otomatis; latar hanya mengganti gambar latar bila layoutnya sama.
  Future<void> applyBackgroundWithLayout({
    required int canvasIndex,
    required LayoutModel layout,
    required LayoutBackgroundModel background,
  }) async {
    if (canvasIndex < 0 || canvasIndex >= state.canvases.length) return;
    applyLayoutForBackground(canvasIndex, layout);
    await setCanvasBackground(canvasIndex, background);
  }

  /// Mengganti layout kanvas dari latar terpilih lalu mengisi slot foto otomatis. Sinkron; gambar
  /// latar dimuat terpisah secara async oleh [setCanvasBackground].
  void applyLayoutForBackground(int canvasIndex, LayoutModel layout) {
    if (canvasIndex < 0 || canvasIndex >= state.canvases.length) return;

    _autoPlacedPhotos = true;
    final current = state.canvases[canvasIndex];
    final layoutChanged = current.layout.layoutId != layout.layoutId;
    if (layoutChanged) {
      state = state.copyWith(
        canvases: state.canvases.mapIndexed((i, c) {
          if (i != canvasIndex) return c;
          return c.copyWith(layout: layout, background: null, photos: {});
        }).toList(),
      );
    }
    if (layoutChanged || state.canvases[canvasIndex].photos.isEmpty) {
      state = _withAutoPlacedPhotos(state);
    }
  }

  /// Mengisi slot semua kanvas dari foto terpilih berurutan (berulang bila slot lebih banyak
  /// daripada foto, sama seperti pelanggan menekan ulang foto yang sama di alur lama). Foto yang
  /// sudah difilter dipakai bila ada, sehingga hasil filter terbaru selalu ikut ke kanvas.
  ///
  /// [preserveMapping] true dipakai saat filter berganti: tiap slot memakai ulang sumber foto
  /// yang sama (termasuk hasil tukar posisi oleh pelanggan) alih-alih mengurutkan ulang.
  EditingViewmodelStateModel _withAutoPlacedPhotos(
    EditingViewmodelStateModel model, {
    bool preserveMapping = false,
  }) {
    if (model.canvases.isEmpty) return model;
    final pool = model.filteredSelectedPhotos ?? model.selectedPhotos;
    if (pool.isEmpty) {
      _slotPhotoSource.clear();
      return model.copyWith(canvases: [
        for (final canvas in model.canvases) canvas.copyWith(photos: {}),
      ]);
    }

    if (!preserveMapping) _slotPhotoSource.clear();
    var sequential = 0;
    final canvases =
        model.canvases.mapIndexed((canvasIndex, canvas) {
      final frames = [...canvas.layout.template.elements.photo]
        ..sort((a, b) => a.photoNumber.compareTo(b.photoNumber));
      final photos = <int, CanvasPhotoModel>{};
      for (final frame in frames) {
        final key = _slotSourceKey(canvasIndex, frame.zIndex);
        final mapped = preserveMapping ? _slotPhotoSource[key] : null;
        final source =
            mapped != null && mapped < pool.length ? mapped : sequential % pool.length;
        _slotPhotoSource[key] = source;
        photos[frame.zIndex] = CanvasPhotoModel(
          id: frame.zIndex,
          imageByte: pool[source].fileBytes,
          settings: preserveMapping
              ? (canvas.photos[frame.zIndex]?.settings ??
                  const CanvasPhotoSettingsModel())
              : const CanvasPhotoSettingsModel(),
        );
        sequential++;
      }
      return canvas.copyWith(photos: photos);
    }).toList();
    return model.copyWith(canvases: canvases);
  }

  /// Menukar posisi foto antar dua slot pada kanvas yang sama (drag & drop di kanvas). Bila slot
  /// tujuan kosong, foto dipindahkan ke sana. Sumber foto tiap slot ikut ditukar supaya hasil
  /// tukar posisi tetap bertahan saat filter diganti.
  void swapCanvasPhotos(int canvasIndex, int fromPhotoIndex, int toPhotoIndex) {
    if (fromPhotoIndex == toPhotoIndex) return;
    if (canvasIndex < 0 || canvasIndex >= state.canvases.length) return;

    final canvas = state.canvases[canvasIndex];
    final from = canvas.photos[fromPhotoIndex];
    if (from == null) return;
    final to = canvas.photos[toPhotoIndex];

    final photos = {...canvas.photos}..remove(fromPhotoIndex);
    photos[toPhotoIndex] = CanvasPhotoModel(
      id: toPhotoIndex,
      imageByte: from.imageByte,
      settings: from.settings,
    );
    if (to != null) {
      photos[fromPhotoIndex] = CanvasPhotoModel(
        id: fromPhotoIndex,
        imageByte: to.imageByte,
        settings: to.settings,
      );
    }

    final fromKey = _slotSourceKey(canvasIndex, fromPhotoIndex);
    final toKey = _slotSourceKey(canvasIndex, toPhotoIndex);
    final fromSource = _slotPhotoSource[fromKey];
    final toSource = _slotPhotoSource[toKey];
    if (fromSource != null) {
      _slotPhotoSource[toKey] = fromSource;
    } else {
      _slotPhotoSource.remove(toKey);
    }
    if (to != null && toSource != null) {
      _slotPhotoSource[fromKey] = toSource;
    } else {
      _slotPhotoSource.remove(fromKey);
    }

    state = state.copyWith(
      canvases: state.canvases
          .mapIndexed((i, c) => i == canvasIndex ? c.copyWith(photos: photos) : c)
          .toList(),
      ui: state.ui.copyWith(selectedCanvasPhoto: null),
    );
  }

  void setCanvasStickers(int canvasIndex, List<CanvasStickerModel> stickers) {
    state = state.copyWith(
      canvases: state.canvases.mapIndexed((i, c) {
        if (i == canvasIndex) {
          return c.copyWith(stickers: stickers);
        }
        return c;
      }).toList(),
    );
  }

  void setUiSelectedCanvasIndex(int index) {
    state = state.copyWith(
      ui: state.ui.copyWith(
        selectedCanvasIndex: index,
        selectedCanvasPhoto: null,
      ),
    );
  }

  void setUiSelectedFilterCategoryId(int? id) {
    state = state.copyWith(
      ui: state.ui.copyWith(
        selectedFilterCategoryId: id,
      ),
    );
  }

  void setUiSelectedFilterId(int? id) {
    state = state.copyWith(
      ui: state.ui.copyWith(
        selectedFilterId: id,
      ),
    );
  }

  void setUiSelectedBackgroundCategoryId(int? id) {
    state = state.copyWith(
      ui: state.ui.copyWith(
        selectedBackgroundCategoryId: id,
      ),
    );
  }

  void setUiSelectedStickerCategoryId(int? id) {
    state = state.copyWith(
      ui: state.ui.copyWith(
        selectedStickerCategoryId: id,
      ),
    );
  }

  void setUiSelectedCanvasPhoto(
      UiSelectedCanvasPhotoModel? selectedCanvasPhoto) {
    state = state.copyWith(
      ui: state.ui.copyWith(
        selectedCanvasPhoto: selectedCanvasPhoto,
      ),
    );
  }

  void setCanvasPhotoSettings(
    int canvasIndex,
    int photoIndex,
    CanvasPhotoSettingsModel Function(CanvasPhotoSettingsModel oldSettings)
        settings,
  ) {
    state = state.copyWith(
      canvases: state.canvases.mapIndexed((cI, canvas) {
        if (cI == canvasIndex) {
          return canvas.copyWith(
            photos: {
              ...canvas.photos,
              photoIndex: canvas.photos[photoIndex]!.copyWith(
                settings: settings(canvas.photos[photoIndex]!.settings),
              ),
            },
          );
        }
        return canvas;
      }).toList(),
    );
  }

  /// Posisi seret stiker tidak dibaca oleh widget mana pun; dulu tiap gerakan jari menulis ulang seluruh state
  /// editor (puluhan kali per detik) sehingga seret stiker patah-patah. Sekarang hanya diisi bila benar berubah
  /// secara bermakna (null = selesai menyeret).
  void setUiSelectedStickerDragPosition(Offset? position) {
    final current = state.ui.selectedStickerDragPosition;
    if (position != null && current != null) return;
    if (position == null && current == null) return;
    state = state.copyWith(
      ui: state.ui.copyWith(
        selectedStickerDragPosition: position,
      ),
    );
  }

  void setDummyCapturedPhotos(List<PhotoFileModel> photos) {
    state = state.copyWith(
      capturedPhotos: photos,
    );
  }

  void reset() {
    _sessionTimer?.cancel();
    _resetPreparation();
    _resetFilterCaches();
    _autoPlacedPhotos = false;
    _slotPhotoSource.clear();
    state = _initialState;
  }
}

/// This top-level asynchronous function runs in a separate isolate.
Future<List<Uint8List>> _applyLutToImagesIsolate(
  Map<String, dynamic> params,
) async {
  final stopwatch = Stopwatch()..start();
  final filteredImages = applyLutToImages(params.cast<String, Object>());

  stopwatch.stop();
  debugPrint(
      '_applyLutToImagesIsolate took ${stopwatch.elapsedMilliseconds}ms');

  return filteredImages;
}

/// Membagi [items] bergantian (round-robin) ke paling banyak [maxWorkers] isolate lewat [task] dan
/// menggabungkan hasil sesuai urutan asli. [task] berjalan di isolate utama dan membungkus `compute`,
/// jadi closure tetap boleh dipakai di sini.
Future<List<R>> _mapChunks<T, R>(
  List<T> items, {
  required int maxWorkers,
  required Future<List<R>> Function(List<T> chunk) task,
}) async {
  final count = items.length;
  if (count == 0) return <R>[];

  final workers = count < maxWorkers ? count : maxWorkers;
  if (workers == 1) return task(items);

  final buckets = List.generate(workers, (_) => <int>[]);
  for (var i = 0; i < count; i++) {
    buckets[i % workers].add(i);
  }

  final results = List<R?>.filled(count, null);
  await Future.wait(buckets.map((indexes) async {
    final chunkResults = await task([for (final i in indexes) items[i]]);
    for (var k = 0; k < indexes.length; k++) {
      results[indexes[k]] = chunkResults[k];
    }
  }));

  return [for (final r in results) r!];
}

/// Foto kerja beserta panjang byte sumbernya (berjaga-jaga jalur sama dipakai foto berbeda antar sesi).
class _PreparedPhotoEntry {
  const _PreparedPhotoEntry({
    required this.photo,
    required this.sourceByteLength,
  });

  final PreparedPhoto photo;
  final int sourceByteLength;
}

/// Permintaan persiapan satu foto yang menunggu di antrean batch (maks 3 decode paralel).
class _PrepareRequest {
  const _PrepareRequest({
    required this.key,
    required this.photo,
    required this.completer,
    required this.generation,
  });

  final String key;
  final PhotoFileModel photo;
  final Completer<PreparedPhoto> completer;
  final int generation;
}

@riverpod
class PhotoSubmissionViewmodel extends _$PhotoSubmissionViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, List<SubmittedPhotoModel>>> submitPhotos() async {
    state = const AsyncLoading();

    final transactionId = ref.read(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.transactionId));
    final transactionCode = ref.read(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.transactionCode));
    final photos =
        ref.read(editingViewmodelProvider.select((v) => v.capturedPhotos));
    final selectedPhotos =
        ref.read(editingViewmodelProvider.select((v) => v.selectedPhotos));

    // Mode cloud: unggah tiap foto ke BFF (S3) lebih dulu; submit memakai path hasilnya
    // dan menandai is_uploaded agar server tidak menarik foto dari kamera.
    final env = ref.read(configurationsNotifierProvider).environment;
    final cloudPaths = <String, String>{};
    if (env.cloudPhotos) {
      // Tunggu unggahan latar belakang dari sesi foto (bila ada) agar tidak terunggah dua kali.
      await pendingCloudUpload;
      final cloud = ref.read(cloudPhotoRepositoryProvider);
      final camera = ref.read(dedicatedCameraRepositoryProvider);
      final knownCloud = ref.read(cloudPhotoPathsProvider);
      final cloudPrefix = 'photobox/${transactionCode}/';
      final uploads = await Future.wait(photos.map((photo) async {
        // Sudah di cloud (dimuat dari server di tab pengedit, atau diunggah saat sesi pengambilan):
        // pakai path yang ada, tanpa unggah ulang.
        if (photo.filePath.startsWith(cloudPrefix)) {
          return Right<Failure, MapEntry<String, String>>(
              MapEntry(photo.filePath, photo.filePath));
        }
        final known = knownCloud[photo.filePath];
        if (known != null) {
          return Right<Failure, MapEntry<String, String>>(
              MapEntry(photo.filePath, known));
        }
        // Ambil berkas asli dari server kamera; bila gagal pakai byte yang sudah ada.
        final original = await camera.preview(pathImage: photo.filePath);
        final bytes = original.fold((_) => photo.fileBytes, (r) => r.fileBytes);
        final uploaded =
            await cloud.upload(transactionId: transactionId, bytes: bytes);
        return uploaded.map((r) => MapEntry(photo.filePath, r.filePath));
      }));

      // Simpan hasil parsial supaya saat retry hanya foto yang gagal yang diunggah lagi.
      final succeededUploads = uploads
          .map((result) => result.fold((_) => null, (entry) => entry))
          .whereType<MapEntry<String, String>>();
      if (succeededUploads.isNotEmpty) {
        ref.read(cloudPhotoPathsProvider.notifier).update(
              (paths) => {
                ...paths,
                for (final entry in succeededUploads) entry.key: entry.value,
              },
            );
      }

      final failed = uploads.firstWhereOrNull((e) => e.isLeft());
      if (failed != null) {
        final Failure failure =
            failed.fold((l) => l, (_) => AppFailure('Photo upload failed'));
        state = AsyncValue.error(failure, StackTrace.current);
        return Left(failure);
      }
      for (final entry in uploads.map((e) => e.getOrElse((l) => throw l))) {
        cloudPaths[entry.key] = entry.value;
      }
    }

    final res = await ref
        .read(editingRepositoryProvider)
        .submitPhotos(PhotosSubmitRequestModel(
          transactionId: transactionId,
          photos: photos
              .map(
                (photo) => PhotoModel(
                  photoUrl: cloudPaths[photo.filePath] ?? photo.filePath,
                  isSelected: selectedPhotos.any(
                    (selectedPhoto) => selectedPhoto.filePath == photo.filePath,
                  ),
                  isEdited: false,
                  isUploaded: cloudPaths.containsKey(photo.filePath),
                ),
              )
              .toList(),
        ));

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}

/// Kemajuan unduhan foto di tahap pilih foto (jumlah foto yang sudah selesai dari total).
final photoDownloadProgressProvider =
    StateProvider<({int done, int total})>((ref) => (done: 0, total: 0));

@riverpod
class PhotoDownloadViewmodel extends _$PhotoDownloadViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, List<PhotoFileModel>>> downloadPhotos() async {
    state = const AsyncLoading();

    final env = ref.read(configurationsNotifierProvider).environment;
    final canGetPhotosFromCameraServer = env.bffApiUrl != env.cameraApiUrl;
    final transaction = ref
        .read(photoboothWorkflowViewmodelProvider.select((v) => v.transaction));
    final transactionPhotoPaths = (transaction.photos ?? [])
        .map((photo) => photo.filePath)
        .where((path) => path.trim().isNotEmpty)
        .toList();

    Either<Failure, List<PhotoFileModel>>? downloadBatchRes;
    Failure? failure;

    if (transactionPhotoPaths.isNotEmpty) {
      // Use the paths attached to the transaction so older transactions do not
      // get looked up in a folder named with today's date.
      downloadBatchRes = await _downloadPhotosBatch(transactionPhotoPaths);
    } else if (canGetPhotosFromCameraServer) {
      // Development environment only where BFF server and Camera server are in different local network.
      // Temporary
      final photosFolder =
          ref.read(photosFolderProvider(transaction.transactionCode));
      final imageListRes = await ref
          .read(dedicatedCameraRepositoryProvider)
          .imageList(photosFolder);

      await imageListRes.fold(
        (l) async {
          failure = l;
          return state = AsyncValue.error(l, StackTrace.current);
        },
        (r) async => downloadBatchRes = await _downloadPhotosBatch(r),
      );
      // Temporary closing
    } else {
      // TODO: Test with real-live environment
      downloadBatchRes = await _downloadPhotosBatch(transactionPhotoPaths);
    }

    downloadBatchRes?.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return downloadBatchRes ?? Left(failure!);
  }

  Future<Either<Failure, List<PhotoFileModel>>> _downloadPhotosBatch(
    List<String> filePaths,
  ) async {
    try {
      final env = ref.read(configurationsNotifierProvider).environment;
      final transaction = ref.read(
          photoboothWorkflowViewmodelProvider.select((v) => v.transaction));
      final cloudPrefix = 'photobox/${transaction.transactionCode}/';
      final progress = ref.read(photoDownloadProgressProvider.notifier);
      progress.state = (done: 0, total: filePaths.length);
      final photos = await Future.wait(filePaths.map((e) async {
        final res = await (env.cloudPhotos && e.startsWith(cloudPrefix)
            ? ref
                .read(cloudPhotoRepositoryProvider)
                .fetch(transactionId: transaction.transactionId, photoUrl: e)
            : ref
                .read(dedicatedCameraRepositoryProvider)
                .preview(pathImage: e));
        final p = progress.state;
        progress.state = (done: p.done + 1, total: p.total);
        return res;
      }));
      final res =
          photos.map((res) => res.fold((l) => throw l, (r) => r)).toList();
      return Right(res);
    } catch (e) {
      if (e is Failure) return Left(e);
      return Left(AppFailure(e.toString()));
    }
  }
}

@riverpod
class IsCanvasListVisible extends _$IsCanvasListVisible {
  @override
  bool build() => false;
  void setVisibility(bool visible) => state = visible;
}

@riverpod
class CanvasUploadAndSubmissionViewmodel
    extends _$CanvasUploadAndSubmissionViewmodel {
  @override
  Future<void> build() async {}

  Future<CanvasUploadAndSubmissionResponseModel> uploadAndSubmitCanvas(
      WidgetRef ref) async {
    state = const AsyncLoading();

    var res = CanvasUploadAndSubmissionResponseModel(
      upload: [],
      submission: Left(AppFailure('There is no canvas to submit')),
    );

    final transaction = ref
        .read(photoboothWorkflowViewmodelProvider.select((v) => v.transaction));
    final canvases =
        ref.read(editingViewmodelProvider.select((v) => v.canvases));

    ref.read(isCanvasListVisibleProvider.notifier).setVisibility(true);
    await Future.delayed(const Duration(seconds: 1));

    final cloudMode =
        ref.read(configurationsNotifierProvider).environment.cloudPhotos;

    // Satu kanvas pada satu waktu: ambil gambar -> unggah -> lepas byte-nya, baru kanvas berikutnya. Sebelumnya semua kanvas
    // diambil paralel (PNG belasan MB + gambar mentah puluhan MB masing-masing) sehingga tab kehabisan memori dan aplikasi
    // dimatikan sistem tanpa pesan error.
    final uploadRes = <Either<Failure, PhotoPathModel>>[];
    try {
      for (final (i, canvas) in canvases.indexed) {
        final bytes = await _saveImageToGallery(ref, canvas.id);
        if (bytes == null || bytes.isEmpty) {
          uploadRes
              .add(Left(AppFailure('Gagal mengambil gambar kanvas ${i + 1}')));
          break;
        }
        debugPrint(
            '[canvas] ${i + 1}/${canvases.length} siap diunggah: ${bytes.length} byte');
        final r = cloudMode
            ? await ref
                .read(cloudPhotoRepositoryProvider)
                .upload(transactionId: transaction.transactionId, bytes: bytes)
            : await ref.read(dedicatedCameraRepositoryProvider).uploadImage(
                bytes: bytes,
                filename: 'CANVAS_$i',
                path: ref
                    .read(photosFolderProvider(transaction.transactionCode)));
        uploadRes.add(r);
        if (r.isLeft()) break;
      }
    } catch (e, st) {
      debugPrint('[canvas] gagal menyimpan hasil edit: $e\n$st');
      uploadRes.add(Left(AppFailure('Gagal menyimpan hasil edit: $e')));
    } finally {
      ref.read(isCanvasListVisibleProvider.notifier).setVisibility(false);
    }

    res = res.copyWith(upload: uploadRes);

    final error = uploadRes.firstWhereOrNull((e) => e.isLeft());
    if (error != null) {
      state = AsyncValue.error(error, StackTrace.current);
      return res;
    }

    final uploadedCanvases =
        uploadRes.map((e) => e.getOrElse((l) => throw l)).toList();

    final submitRes = await ref
        .read(editingRepositoryProvider)
        .submitPhotos(PhotosSubmitRequestModel(
          transactionId: transaction.transactionId,
          photos: uploadedCanvases
              .map(
                (canvas) => PhotoModel(
                  photoUrl: canvas.filePath,
                  isSelected: false,
                  isEdited: true,
                  isUploaded: cloudMode,
                ),
              )
              .toList(),
        ));

    res = res.copyWith(submission: submitRes);

    submitRes.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }

  Future<Uint8List?> _saveImageToGallery(WidgetRef ref, String id) async {
    final repaintBoundaryKey = ref.read(getGlobalKeyProvider(id));
    final imageBytes = await _captureWidget(ref.context, repaintBoundaryKey);

    return imageBytes;
  }

  Future<Uint8List?> _captureWidget(
    BuildContext context,
    GlobalKey repaintBoundaryKey,
  ) async {
    try {
      // Find the RenderObject associated with the GlobalKey
      final RenderRepaintBoundary? boundary = repaintBoundaryKey.currentContext
          ?.findRenderObject() as RenderRepaintBoundary?;

      if (boundary == null) {
        debugPrint("Error: RepaintBoundary not found.");
        return null;
      }

      final maxDim = canvasExportMaxDim(
          isAndroid: defaultTargetPlatform == TargetPlatform.android);
      final pixelRatio = canvasExportPixelRatio(
          boundary.size.width, boundary.size.height, maxDim);
      if (pixelRatio == null) {
        debugPrint("Error: invalid canvas size ${boundary.size}.");
        return null;
      }
      final ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
      final ByteData? byteData;
      try {
        // Convert the image to byte data in PNG format
        byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      } finally {
        image.dispose(); // lepaskan memori native segera, jangan menunggu GC
      }

      if (byteData == null) {
        debugPrint("Error: Could not convert image to byte data.");
        return null;
      }

      // Convert the byte data to Uint8List
      final Uint8List pngBytes = byteData.buffer.asUint8List();
      return pngBytes;
    } catch (e) {
      debugPrint("Error capturing widget: $e");
      return null;
    }
  }
}
