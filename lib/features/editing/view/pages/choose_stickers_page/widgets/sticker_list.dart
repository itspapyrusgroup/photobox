import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/numbered_pagination.dart';
import 'package:papyrusphotobox/features/editing/model/sticker_model.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class StickerList extends ConsumerWidget {
  const StickerList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryId = ref.watch(
      editingViewmodelProvider.select((v) => v.ui.selectedStickerCategoryId),
    );

    if (categoryId <= 0) {
      return ref.watch(getStickerCategoriesProvider).when(
            data: (categories) => categories.isEmpty
                ? const ErrorMessage(message: 'Data belum tersedia.')
                : const Center(child: CircularProgressIndicator()),
            error: (error, _) => ErrorMessage(message: error.toString()),
            loading: () => const Center(child: CircularProgressIndicator()),
          );
    }

    return _PaginatedStickerList(
      key: ValueKey(categoryId),
      categoryId: categoryId,
    );
  }
}

class _PaginatedStickerList extends ConsumerStatefulWidget {
  const _PaginatedStickerList({
    super.key,
    required this.categoryId,
  });

  final int categoryId;

  @override
  ConsumerState<_PaginatedStickerList> createState() =>
      _PaginatedStickerListState();
}

class _PaginatedStickerListState extends ConsumerState<_PaginatedStickerList> {
  static const _pageSize = stickerPageSize;

  List<StickerModel> _items = [];
  int _currentPage = 1;
  int? _totalPages;
  bool _isLoading = true;
  bool _hasMore = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadPage(1, force: true);
    });
  }

  void _onStickerTap(Uint8List imageBytes) {
    final selectedCanvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    final currentStickers = ref.read(editingViewmodelProvider
        .select((v) => v.canvases[selectedCanvasIndex].stickers));

    final newSticker = CanvasStickerModel(
      id: math.Random().nextInt(1000).toString(),
      imageBytes: imageBytes,
      position: const Offset(100, 100),
      size: const Size(200, 200),
      rotation: 0.0,
    );

    ref.read(editingViewmodelProvider.notifier).setCanvasStickers(
        selectedCanvasIndex, [...currentStickers, newSticker]);
  }

  Future<void> _loadPage(int page, {bool force = false}) async {
    if (_isLoading && !force) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final result = await ref.read(editingRepositoryProvider).getStickerPage(
            widget.categoryId,
            skip: (page - 1) * _pageSize,
            limit: _pageSize,
          );
      if (!mounted) return;

      result.fold(
        (failure) => setState(() {
          _isLoading = false;
          _error = failure.toString();
        }),
        (resultPage) => setState(() {
          _items = resultPage.items;
          _currentPage = page;
          _totalPages = resultPage.pageCount;
          _hasMore = resultPage.items.length == _pageSize &&
              (_totalPages == null || page < _totalPages!);
          _isLoading = false;
        }),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = error.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty && !_isLoading) {
      return ErrorMessage(message: _error ?? 'Data belum tersedia.');
    }

    return Column(
      children: [
        Expanded(
          child: _items.isEmpty
              ? const Center(child: InlineProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () => _loadPage(_currentPage),
                  child: HorizontalGalleryView(
                    clipBehavior: Clip.none,
                    // Siapkan kartu di luar layar agar tidak muncul tiba-tiba (patah-patah) saat digeser.
                    cacheExtent: 600,
                    separator: SizedBox.square(dimension: 15.h),
                    photos: _items
                        .map(
                          (sticker) => StickerCard(
                            imagePath: sticker.imageUrl,
                            onTap: _onStickerTap,
                          ),
                        )
                        .toList(),
                  ),
                ),
        ),
        if (_error != null && _items.isNotEmpty)
          Text(
            'Stiker gagal dimuat: $_error',
            textAlign: TextAlign.center,
          ),
        if (_isLoading && _items.isNotEmpty) const InlineProgressIndicator(),
        if (_totalPages == null ? _hasMore : _totalPages! > 1)
          NumberedPagination(
            currentPage: _currentPage,
            totalPages: _totalPages,
            hasMore: _hasMore,
            isLoading: _isLoading,
            onPageSelected: _loadPage,
          ),
      ],
    );
  }
}
