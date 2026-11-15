import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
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
                ? const ErrorMessage(message: 'Data is unavailable.')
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
  static const _pageSize = editingAssetPageSize;

  final _loadedMore = <StickerModel>[];
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _loadMoreError;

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

  Future<void> _loadMore(int skip) async {
    if (_isLoadingMore || !_hasMore) return;
    setState(() {
      _isLoadingMore = true;
      _loadMoreError = null;
    });

    try {
      final result = await ref.read(editingRepositoryProvider).getStickers(
            widget.categoryId,
            skip: skip,
            limit: _pageSize,
          );
      if (!mounted) return;

      result.fold(
        (failure) => setState(() {
          _isLoadingMore = false;
          _loadMoreError = failure.toString();
        }),
        (page) => setState(() {
          _loadedMore.addAll(page);
          _hasMore = page.length == _pageSize;
          _isLoadingMore = false;
        }),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingMore = false;
        _loadMoreError = error.toString();
      });
    }
  }

  Future<void> _refresh(
    Future<List<StickerModel>> Function() refresh,
  ) async {
    setState(() {
      _loadedMore.clear();
      _hasMore = true;
      _loadMoreError = null;
    });
    await refresh();
  }

  @override
  Widget build(BuildContext context) {
    final provider = getStickersProvider(widget.categoryId);

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () {
        setState(() {
          _loadedMore.clear();
          _hasMore = true;
          _loadMoreError = null;
        });
        ref.invalidate(provider);
      },
      skipLoadingOnRefresh: true,
      data: (firstPage) {
        final stickers = [...firstPage, ..._loadedMore];
        if (stickers.isEmpty) {
          return const ErrorMessage(message: 'Data is unavailable.');
        }

        final canLoadMore = firstPage.length == _pageSize && _hasMore;

        return Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _refresh(() => ref.refresh(provider.future)),
                child: HorizontalGalleryView(
                  clipBehavior: Clip.none,
                  separator: SizedBox.square(dimension: 15.h),
                  photos: stickers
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
            if (_isLoadingMore) const CircularProgressIndicator(),
            if (_loadMoreError != null)
              Text(
                'Failed to load more stickers: $_loadMoreError',
                textAlign: TextAlign.center,
              ),
            if (canLoadMore)
              TextButton(
                onPressed:
                    _isLoadingMore ? null : () => _loadMore(stickers.length),
                child: Text(_loadMoreError == null ? 'Load more' : 'Retry'),
              ),
          ],
        );
      },
    );
  }
}
