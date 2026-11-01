import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';

class FullscreenProgressIndicator extends StatelessWidget {
  const FullscreenProgressIndicator({
    super.key,
    this.text = 'Wait a minute ...',
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        spacing: 30.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          InlineProgressIndicator(size: 100.h),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.bandicoot,
              fontSize: 20.h,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
