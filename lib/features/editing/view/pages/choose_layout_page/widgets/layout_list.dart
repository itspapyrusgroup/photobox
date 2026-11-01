import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/layout_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class LayoutList extends ConsumerWidget {
  const LayoutList({super.key});

  void _onLayoutSelected(WidgetRef ref, LayoutModel layout) {
    final canvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    ref.read(editingViewmodelProvider.notifier)
      ..setCanvasLayout(canvasIndex, layout)
      ..setUiSelectedCanvasPhoto(null);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getLayoutsProvider;

    final selectedCanvasIndex = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    final selectedLayoutId = ref.watch(editingViewmodelProvider.select((v) =>
        v.canvases.elementAtOrNull(selectedCanvasIndex)?.layout.layoutId));

    return MyCard(
      padding: const EdgeInsets.symmetric(vertical: 30).h,
      child: Column(
        spacing: 24.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30).h,
            child: Text(
              'Layouts',
              style: TextStyle(
                color: Colors.black,
                fontSize: 24.h,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          AsyncValueWidget(
            value: ref.watch(provider),
            refreshAction: () => ref.invalidate(provider),
            skipLoadingOnRefresh: true,
            loading: (defaultWidget) => SizedBox(
              height: 177.h,
              child: defaultWidget,
            ),
            data: (data) => RefreshIndicator(
              onRefresh: () => ref.refresh(provider.future),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30).h,
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  spacing: 15.h,
                  children: data
                      .map(
                        (layout) => Pressable(
                          onTap: () => _onLayoutSelected(ref, layout),
                          child: LayoutCard(
                            layout: layout,
                            isSelected: layout.layoutId == selectedLayoutId,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
