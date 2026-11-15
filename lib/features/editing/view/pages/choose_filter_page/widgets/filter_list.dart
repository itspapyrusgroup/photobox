import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/utils/image.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/editing/model/filter_model.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filter_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class FilterList extends ConsumerStatefulWidget {
  const FilterList({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FilterListState();
}

class _FilterListState extends ConsumerState<FilterList> {
  int? _applyingFilterId;
  final Map<String, Uint8List?> _previewBytesByBase64 = {};

  Uint8List? _previewBytes(String? base64) {
    if (base64 == null) return null;
    return _previewBytesByBase64.putIfAbsent(
      base64,
      () => convertBase64ImageToBytes(base64),
    );
  }

  Future<void> _onFilterSelected(WidgetRef ref, int id) async {
    setState(() => _applyingFilterId = id);

    try {
      final categoryId = ref.read(editingViewmodelProvider
          .select((v) => v.ui.selectedFilterCategoryId));
      final selectedFilterFileUrl =
          (await ref.read(getFiltersProvider(categoryId).future))
              .firstWhereOrNull((e) => e.filterId == id)
              ?.fileUrl;
      final selectedFilterBytes =
          await ref.read(getDocumentProvider(selectedFilterFileUrl).future);

      await ref
          .read(editingViewmodelProvider.notifier)
          .applyFilter(selectedFilterBytes);
      ref.read(editingViewmodelProvider.notifier).setUiSelectedFilterId(id);
    } catch (e) {
      debugPrint('Error in _onFilterSelected: $e');
    }

    setState(() => _applyingFilterId = null);
  }

  @override
  Widget build(BuildContext context) {
    final categoryId = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedFilterCategoryId));
    final filtersProvider = getFiltersProvider(categoryId);

    final selectedFilterId = ref
        .watch(editingViewmodelProvider.select((v) => v.ui.selectedFilterId));

    return AsyncValueWidget(
      value: ref.watch(filtersProvider),
      refreshAction: () => ref.invalidate(filtersProvider),
      skipLoadingOnRefresh: true,
      loading: (defaultWidget) => SizedBox(
        height: 140.h,
        child: defaultWidget,
      ),
      error: (_, __, defaultWidget) => SizedBox(
        height: 140.h,
        child: defaultWidget,
      ),
      data: (data) {
        if (data.isEmpty) return const SizedBox.shrink();

        return SizedBox(
          height: 140.h,
          child: RefreshIndicator(
            onRefresh: () => ref.refresh(filtersProvider.future),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 30).h,
              clipBehavior: Clip.none,
              child: Row(
                spacing: 15.h,
                children: [
                  const FilterModel(
                    filterId: -1,
                    categoryId: -1,
                    name: 'None',
                    fileUrl: '',
                  ),
                  ...data
                ]
                    .map(
                      (e) => Pressable(
                        onTap: e.filterId == selectedFilterId ||
                                _applyingFilterId != null
                            ? null
                            : () => _onFilterSelected(ref, e.filterId),
                        child: Stack(
                          children: [
                            FilterCard(
                              name: e.name,
                              filterPreview: _previewBytes(e.filterPreview),
                              isSelected: e.filterId == selectedFilterId,
                            ),
                            if (e.filterId == _applyingFilterId)
                              const Positioned.fill(
                                child: _ApplyingFilterOverlay(),
                              ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ApplyingFilterOverlay extends StatelessWidget {
  const _ApplyingFilterOverlay();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: Colors.black26,
      child: Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );
  }
}
