import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/selectable_box.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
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
  static const _pageSize = editingAssetPageSize;

  final _loadedMore = <LayoutBackgroundModel>[];
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _loadMoreError;

  Future<void> _loadMore(int skip) async {
    if (_isLoadingMore || !_hasMore) return;
    setState(() {
      _isLoadingMore = true;
      _loadMoreError = null;
    });

    try {
      final result =
          await ref.read(editingRepositoryProvider).getLayoutBackgrounds(
                widget.layoutId,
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
    Future<List<LayoutBackgroundModel>> Function() refresh,
  ) async {
    setState(() {
      _loadedMore.clear();
      _hasMore = true;
      _loadMoreError = null;
    });
    await refresh();
  }

  void _selectBackground(LayoutBackgroundModel background) {
    final canvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    ref
        .read(editingViewmodelProvider.notifier)
        .setCanvasBackground(canvasIndex, background);
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        getLayoutBackgroundsProvider(widget.layoutId, widget.categoryId);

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
        final backgrounds = [...firstPage, ..._loadedMore];
        if (backgrounds.isEmpty) {
          return const SizedBox.shrink();
        }

        final canLoadMore = firstPage.length == _pageSize && _hasMore;

        return Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _refresh(() => ref.refresh(provider.future)),
                child: HorizontalGalleryView(
                  photos: backgrounds
                      .map(
                        (background) => Pressable(
                          onTap: () => _selectBackground(background),
                          child: SelectableBox(
                            isSelected: background.layoutBackgroundId ==
                                widget.selectedBackgroundId,
                            useBoxShadowOnSelected: true,
                            child:
                                BackgroundCard(imagePath: background.imageUrl),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            if (_isLoadingMore) const InlineProgressIndicator(),
            if (_loadMoreError != null)
              Text(
                'Failed to load more backgrounds: $_loadMoreError',
                textAlign: TextAlign.center,
              ),
            if (canLoadMore)
              TextButton(
                onPressed:
                    _isLoadingMore ? null : () => _loadMore(backgrounds.length),
                child: Text(_loadMoreError == null ? 'Load more' : 'Retry'),
              ),
          ],
        );
      },
    );
  }
}
