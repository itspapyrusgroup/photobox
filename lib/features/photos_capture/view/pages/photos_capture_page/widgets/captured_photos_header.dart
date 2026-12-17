import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/minutes_seconds_timer.dart';
import 'package:papyrusphotobox/core/widgets/page_header_with_back_button.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/captured_photos_counter.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class CapturedPhotosHeader extends ConsumerWidget {
  const CapturedPhotosHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remainingSessionSeconds = ref.watch(
      photosCaptureViewmodelProvider.select((v) => v.remainingSessionSeconds),
    );

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [.0, .3, .6, 1.0],
          colors: [
            Colors.black54,
            Colors.black38,
            Colors.black12,
            Colors.transparent,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(30, 30, 30, 100).h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                CapturedPhotosCounter(),
                PageHeaderWithBackButton(),
              ],
            ),
            MinutesSecondsTimer(
              seconds: remainingSessionSeconds,
              color: MyColors.white,
            ),
          ],
        ),
      ),
    );
  }
}
