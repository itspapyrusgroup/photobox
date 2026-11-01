import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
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
            color: MyColors.fadedJade,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ).h,
              child: Text(
                'Extra Time',
                style: TextStyle(
                  color: MyColors.white,
                  fontSize: 18.h,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        Icon(
          Icons.timer_outlined,
          color: color ?? MyColors.fadedJade,
          size: 28.h,
        ),
        Text(
          formatTime(seconds),
          style: TextStyle(
            color: color ?? MyColors.fadedJade,
            fontFeatures: [const FontFeature.tabularFigures()],
            fontSize: 28.h,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
