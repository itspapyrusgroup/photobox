import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/toggle_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class FilterCategoryList extends ConsumerWidget {
  const FilterCategoryList({super.key});

  void _onFilterCategorySelected(WidgetRef ref, int id) {
    ref
        .read(editingViewmodelProvider.notifier)
        .setUiSelectedFilterCategoryId(id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rightPadding = const EdgeInsets.only(right: 30).h;

    final provider = getFilterCategoriesProvider;
    final selectedFilterCategoryId = ref.watch(
      editingViewmodelProvider.select((v) => v.ui.selectedFilterCategoryId),
    );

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
      data: (data) {
        if (data.isEmpty) return const SizedBox.shrink();

        return RefreshIndicator(
          onRefresh: () => ref.refresh(provider.future),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: rightPadding,
            child: Row(
              spacing: 14.h,
              children: data
                  .map(
                    (e) => ToggleButton(
                      onTap: () => _onFilterCategorySelected(
                        ref,
                        e.filterCategoryId,
                      ),
                      title: e.name,
                      isActive: e.filterCategoryId == selectedFilterCategoryId,
                    ),
                  )
                  .toList(),
            ),
          ),
        );
      },
    );
  }
}
