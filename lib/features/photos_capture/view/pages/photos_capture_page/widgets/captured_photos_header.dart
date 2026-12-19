import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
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

    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 30, 30, 0).h,
      // Wrap: bila lebar layar tidak cukup (portrait), chip waktu turun ke baris berikutnya, tidak terpotong.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.start,
        spacing: 16.h,
        runSpacing: 12.h,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 12.h,
            children: const [
              CapturedPhotosCounter(),
              PageHeaderWithBackButton(),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12).h,
            decoration: BoxDecoration(
              color: StudioColors.ink.withValues(alpha: 0.82),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 10.h,
              children: [
                Text(
                  'Sisa waktu',
                  style: TextStyle(
                    color: StudioColors.paper,
                    fontSize: 20.h,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                MinutesSecondsTimer(
                  seconds: remainingSessionSeconds,
                  color: StudioColors.paper,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
