import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/horizontal_gallery_view.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/selectable_box.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class BackgroundList extends ConsumerWidget {
  const BackgroundList({super.key});

  void _onBackgroundSelected(WidgetRef ref, LayoutBackgroundModel background) {
    final canvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    ref
        .read(editingViewmodelProvider.notifier)
        .setCanvasBackground(canvasIndex, background);
  }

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
    final provider = getLayoutBackgroundsProvider(
      selectedCanvasLayoutId ?? 0,
      selectedBackgroundCategoryId,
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

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      data: (data) {
        if (data.isEmpty) {
          return const ErrorMessage(message: 'Data is unavailable.');
        }

        return RefreshIndicator(
          onRefresh: () => ref.refresh(provider.future),
          child: HorizontalGalleryView(
            photos: data
                .map(
                  (e) => Pressable(
                    onTap: () => _onBackgroundSelected(ref, e),
                    child: SelectableBox(
                      isSelected:
                          e.layoutBackgroundId == selectedLayoutBackgroundId,
                      useBoxShadowOnSelected: true,
                      child: BackgroundCard(imagePath: e.imageUrl),
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
