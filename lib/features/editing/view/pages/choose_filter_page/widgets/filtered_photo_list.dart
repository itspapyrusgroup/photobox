import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filtered_photo_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class FilteredPhotoList extends ConsumerWidget {
  const FilteredPhotoList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPhotos = ref.watch(
      editingViewmodelProvider
          .select((v) => v.filteredSelectedPhotos ?? v.selectedPhotos),
    );
    final selectedFilterId = ref.watch(
      editingViewmodelProvider.select((v) => v.ui.selectedFilterId),
    );

    return ListView.separated(
      key: ValueKey('$selectedFilterId'),
      itemBuilder: (context, index) => FilteredPhotoCard(
        imageBytes: selectedPhotos[index].fileBytes,
      ),
      separatorBuilder: (_, __) => SizedBox(width: 15.h),
      itemCount: selectedPhotos.length,
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 30).h,
    );
  }
}
