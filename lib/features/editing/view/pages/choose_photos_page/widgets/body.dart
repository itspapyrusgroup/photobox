import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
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
      loading: (defaultWidget) => const FullscreenProgressIndicator(
        text: 'Downloading photos. Please wait...',
      ),
      data: (data) => const PhotosSelector(),
    );
  }
}
