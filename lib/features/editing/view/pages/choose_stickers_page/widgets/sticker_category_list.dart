import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/toggle_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class StickerCategoryList extends ConsumerWidget {
  const StickerCategoryList({super.key});

  void _onStickerCategorySelected(WidgetRef ref, int categoryId) {
    ref
        .read(editingViewmodelProvider.notifier)
        .setUiSelectedStickerCategoryId(categoryId);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getStickerCategoriesProvider;

    final selectedStickerCategoryId = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedStickerCategoryId));

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      loading: (_) => const ToggleButton(
        onTap: null,
        title: '...',
        isActive: false,
      ),
      data: (data) => RefreshIndicator(
        onRefresh: () => ref.refresh(provider.future),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 14.h,
            children: data
                .map(
                  (e) => ToggleButton(
                    onTap: () => _onStickerCategorySelected(
                      ref,
                      e.stickerCategoryId,
                    ),
                    title: e.name,
                    isActive: e.stickerCategoryId == selectedStickerCategoryId,
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
