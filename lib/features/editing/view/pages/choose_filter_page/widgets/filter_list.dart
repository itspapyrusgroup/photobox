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
      if (id == -1) {
        await ref.read(editingViewmodelProvider.notifier).applyFilter(null);
        ref.read(editingViewmodelProvider.notifier).setUiSelectedFilterId(id);
        return;
      }

      final categoryId = ref.read(editingViewmodelProvider
          .select((v) => v.ui.selectedFilterCategoryId));
      final selectedFilter =
          (await ref.read(getFiltersProvider(categoryId).future))
              .firstWhereOrNull((filter) => filter.filterId == id);
      if (selectedFilter == null || selectedFilter.fileUrl.isEmpty) {
        throw StateError('The selected filter has no LUT file.');
      }

      final selectedFilterBytes =
          await ref.read(getDocumentProvider(selectedFilter.fileUrl).future);
      if (selectedFilterBytes == null || selectedFilterBytes.isEmpty) {
        throw StateError('The selected filter file is empty.');
      }

      await ref
          .read(editingViewmodelProvider.notifier)
          .applyFilter(selectedFilterBytes, lutKey: selectedFilter.fileUrl);
      ref.read(editingViewmodelProvider.notifier).setUiSelectedFilterId(id);
    } catch (error) {
      debugPrint('Error in _onFilterSelected: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to apply filter: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _applyingFilterId = null);
    }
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
        // Baca + urai LUT filter yang terlihat di latar belakang agar tap pertama tidak menunggu.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          ref.read(editingViewmodelProvider.notifier).prefetchFilterLuts(data);
        });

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
