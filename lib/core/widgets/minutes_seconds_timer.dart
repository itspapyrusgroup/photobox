import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';

class MinutesSecondsTimer extends StatelessWidget {
  const MinutesSecondsTimer({
    super.key,
    required this.seconds,
    this.showExtraTimeLable = false,
    this.color,
  });

  final int seconds;
  final bool showExtraTimeLable;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10.h,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (showExtraTimeLable)
          ColoredBox(
            color: StudioColors.mint,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ).h,
              child: Text(
                'Waktu tambahan',
                style: TextStyle(
                  color: StudioColors.ink,
                  fontSize: 18.h,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        Icon(
          Icons.timer_outlined,
          color: color ?? StudioColors.ink,
          size: 28.h,
        ),
        Text(
          formatTime(seconds),
          style: TextStyle(
            color: color ?? StudioColors.ink,
            fontFeatures: [const FontFeature.tabularFigures()],
            fontSize: 28.h,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
