import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/toggle_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class BackgroundCategoryList extends ConsumerWidget {
  const BackgroundCategoryList({super.key});

  void _onBackgroundCategorySelected(WidgetRef ref, int categoryId) {
    ref
        .read(editingViewmodelProvider.notifier)
        .setUiSelectedBackgroundCategoryId(categoryId);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rightPadding = const EdgeInsets.only(right: 30).h;

    final selectedCanvasLayoutId = ref.watch(editingViewmodelProvider
        .select((v) => v.selectedCanvas?.layout.layoutId));

    final selectedBackgroundCategoryId = ref.watch(editingViewmodelProvider
        .select((v) => v.ui.selectedBackgroundCategoryId));

    final provider = getBackgroundCategoriesProvider(selectedCanvasLayoutId);

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      loading: (_) => Padding(
        padding: rightPadding,
        child: const ToggleButton(
          onTap: null,
          title: '...',
          isActive: false,
        ),
      ),
      data: (data) => RefreshIndicator(
        onRefresh: () => ref.refresh(provider.future),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: rightPadding,
          child: Row(
            spacing: 14.h,
            children: data
                .map(
                  (value) => ToggleButton(
                    onTap: () => _onBackgroundCategorySelected(
                      ref,
                      value.backgroundCategoryId,
                    ),
                    title: value.name,
                    isActive: value.backgroundCategoryId ==
                        selectedBackgroundCategoryId,
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
