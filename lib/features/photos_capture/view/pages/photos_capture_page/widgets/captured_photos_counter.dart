import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class CapturedPhotosCounter extends ConsumerWidget {
  const CapturedPhotosCounter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photosQuota =
        ref.watch(photosCaptureViewmodelProvider.select((v) => v.photosQuota));

    if (photosQuota == null) return const SizedBox.shrink();

    return Text(
      '$photosQuota Photos Available',
      style: TextStyle(
        color: MyColors.white,
        fontSize: 32.h,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
