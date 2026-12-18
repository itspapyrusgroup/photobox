import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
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
      data: (data) => const _PhotosWithTitle(),
    );
  }
}

class _PhotosWithTitle extends ConsumerWidget {
  const _PhotosWithTitle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectLimit = ref.watch(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.serviceSettings.selectLimit));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16.h,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30).h,
          // Satu baris agar ruang foto tetap besar.
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 20.h,
            runSpacing: 4.h,
            children: [
              Text(
                'Pilih $selectLimit foto favoritmu',
                style: StudioText.display(40.h),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 6.h),
                child: Text(
                  'Urutan pilihan = urutan di layout. Sentuh lagi untuk membatalkan.',
                  style: StudioText.body(17.h),
                ),
              ),
            ],
          ),
        ),
        const Expanded(child: PhotosSelector()),
      ],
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
            'Mengambil fotomu, sebentar ya...',
            style: TextStyle(
              color: StudioColors.inkSoft,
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
                color: StudioColors.ink,
                backgroundColor: StudioColors.line,
              ),
            ),
          ),
          if (hasTotal)
            Text(
              '${progress.done} / ${progress.total} foto',
              style: TextStyle(
                color: StudioColors.inkSoft,
                fontSize: 18.h,
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
    );
  }
}
