import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class PrintOutPreviewCard extends ConsumerWidget {
  const PrintOutPreviewCard({
    super.key,
    required this.imagePath,
  });

  final String imagePath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getPhotoBytesProvider(imagePath);

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      loading: (defaultWidget) => SizedBox(
        height: 600.h,
        child: AspectRatio(
          aspectRatio: photoAspectRatio,
          child: defaultWidget,
        ),
      ),
      error: (error, stackTrace, defaultWidget) => SizedBox(
        height: 600.h,
        child: AspectRatio(
          aspectRatio: photoAspectRatio,
          child: defaultWidget,
        ),
      ),
      data: (data) => Image.memory(
        data!.fileBytes,
        height: 600.h,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Image.asset(
          ImageAssets.placeholder,
          height: 600.h,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
