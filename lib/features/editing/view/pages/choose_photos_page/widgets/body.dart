import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_photos_page/widgets/photos_selector.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class Body extends ConsumerWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = photoDownloadViewmodelProvider;

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () =>
          ref.read(photoDownloadViewmodelProvider.notifier).downloadPhotos(),
      skipLoadingOnRefresh: false,
      loading: (defaultWidget) => const _DownloadProgress(),
      data: (data) => const PhotosSelector(),
    );
  }
}

/// Progress unduhan foto dari cloud: batang kemajuan dan "n/total" foto.
class _DownloadProgress extends ConsumerWidget {
  const _DownloadProgress();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(photoDownloadProgressProvider);
    final hasTotal = progress.total > 0;

    return Center(
      child: Column(
        spacing: 24.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Downloading photos. Please wait...',
            style: TextStyle(
              color: MyColors.bandicoot,
              fontSize: 20.h,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(
            width: 420.h,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                key: const ValueKey('photo-download-progress'),
                minHeight: 12.h,
                value: hasTotal ? progress.done / progress.total : null,
              ),
            ),
          ),
          if (hasTotal)
            Text(
              '${progress.done} / ${progress.total} photos',
              style: TextStyle(
                color: MyColors.bandicoot,
                fontSize: 18.h,
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
    );
  }
}
