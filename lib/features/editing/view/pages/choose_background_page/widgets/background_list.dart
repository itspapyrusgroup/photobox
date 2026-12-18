import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/numbered_pagination.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/selectable_box.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/repositories/document_thumbnails.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class BackgroundList extends ConsumerWidget {
  const BackgroundList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCanvasIndex = ref.watch(
      editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex),
    );
    final selectedCanvasLayoutId = ref.watch(
      editingViewmodelProvider.select(
        (v) => v.canvases.elementAtOrNull(selectedCanvasIndex)?.layout.layoutId,
      ),
    );
    final selectedBackgroundCategoryId = ref.watch(
      editingViewmodelProvider.select((v) => v.ui.selectedBackgroundCategoryId),
    );
    final selectedLayoutBackgroundId = ref.watch(
      editingViewmodelProvider.select(
        (v) => v.canvases
            .elementAtOrNull(selectedCanvasIndex)
            ?.background
            ?.layoutBackground
            .layoutBackgroundId,
      ),
    );

    if (selectedCanvasLayoutId == null) {
      return const Center(child: InlineProgressIndicator());
    }

    if (selectedBackgroundCategoryId <= 0) {
      return ref
          .watch(getBackgroundCategoriesProvider(selectedCanvasLayoutId))
          .when(
            data: (categories) => categories.isEmpty
                ? const SizedBox.shrink()
                : const Center(child: InlineProgressIndicator()),
            error: (error, _) => ErrorMessage(message: error.toString()),
            loading: () => const InlineProgressIndicator(),
          );
    }

    return _PaginatedBackgroundList(
      key: ValueKey('$selectedCanvasLayoutId-$selectedBackgroundCategoryId'),
      layoutId: selectedCanvasLayoutId,
      categoryId: selectedBackgroundCategoryId,
      selectedBackgroundId: selectedLayoutBackgroundId,
    );
  }
}

class _PaginatedBackgroundList extends ConsumerStatefulWidget {
  const _PaginatedBackgroundList({
    super.key,
    required this.layoutId,
    required this.categoryId,
    required this.selectedBackgroundId,
  });

  final int layoutId;
  final int categoryId;
  final String? selectedBackgroundId;

  @override
  ConsumerState<_PaginatedBackgroundList> createState() =>
      _PaginatedBackgroundListState();
}

class _PaginatedBackgroundListState
    extends ConsumerState<_PaginatedBackgroundList> {
  static const _pageSize = backgroundPageSize;

  List<LayoutBackgroundModel> _items = [];
  int _currentPage = 1;
  int? _totalPages;
  bool _isLoading = false;
  bool _hasMore = true;
  String? _applyingBackgroundId;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadPage(1));
  }

  Future<void> _loadPage(int page) async {
    if (_isLoading) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final result =
          await ref.read(editingRepositoryProvider).getLayoutBackgroundPage(
                widget.layoutId,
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
        (resultPage) {
          setState(() {
            _items = resultPage.items;
            _currentPage = page;
            _totalPages = resultPage.pageCount;
            _hasMore = resultPage.items.length == _pageSize &&
                (_totalPages == null || page < _totalPages!);
            _isLoading = false;
          });
          // Download full-size theme backgrounds in the background so applying
          // one is immediate. getDocumentProvider reuses the device cache when
          // the image path is unchanged.
          unawaited(_prefetchBackgroundImages(resultPage.items));
        },
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = error.toString();
      });
    }
  }

  Future<void> _prefetchBackgroundImages(
    List<LayoutBackgroundModel> backgrounds,
  ) async {
    for (final background in backgrounds) {
      if (!mounted) return;
      if (background.imageUrl.isEmpty) continue;
      try {
        await updateCachedBackgroundImagePath(
          backgroundId: background.layoutBackgroundId,
          imagePath: background.imageUrl,
        );
        await ref.read(getDocumentProvider(background.imageUrl).future);
      } catch (error) {
        // Keep the gallery usable; selecting the background can retry loading.
        debugPrint(
          '[background] prefetch failed for ${background.imageUrl}: $error',
        );
      }
    }
  }

  Future<void> _selectBackground(LayoutBackgroundModel background) async {
    if (_applyingBackgroundId != null) return;
    setState(() => _applyingBackgroundId = background.layoutBackgroundId);
    final canvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    try {
      await ref
          .read(editingViewmodelProvider.notifier)
          .setCanvasBackground(canvasIndex, background);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menerapkan background: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _applyingBackgroundId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: _items.isEmpty
              ? _isLoading
                  ? const Center(child: InlineProgressIndicator())
                  : _error != null
                      ? ErrorMessage(message: _error!)
                      : const SizedBox.shrink()
              : RefreshIndicator(
                  onRefresh: () => _loadPage(_currentPage),
                  child: HorizontalGalleryView(
                    cacheExtent: 0,
                    photos: _items
                        .map(
                          (background) => Pressable(
                            onTap: _applyingBackgroundId != null
                                ? null
                                : () => _selectBackground(background),
                            child: SelectableBox(
                              isSelected: background.layoutBackgroundId ==
                                  widget.selectedBackgroundId,
                              useBoxShadowOnSelected: true,
                              child: Stack(
                                children: [
                                  BackgroundCard(
                                      imagePath: background.imageUrl),
                                  if (_applyingBackgroundId ==
                                      background.layoutBackgroundId)
                                    const Positioned.fill(
                                      child: ColoredBox(
                                        color: Colors.black38,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
        ),
        if (_error != null && _items.isNotEmpty)
          Text(
            'Failed to load backgrounds: $_error',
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
