import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/utils/fullscreen.dart';
import 'package:papyrusphotobox/core/widgets/menu_list_dialog.dart';
import 'package:papyrusphotobox/core/widgets/multi_gesture_button.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class Instruction extends StatelessWidget {
  const Instruction({
    super.key,
    this.onScanButtonPressed,
    this.additionalWidget,
  });

  final void Function()? onScanButtonPressed;
  final Widget? additionalWidget;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MultiGestureButton(
          onRapidTaps: toggleFullscreen,
          onLongPress: () => showMenuListDialog(context),
          child: Image.asset(ImageAssets.papyrusLogoWide, height: 60.h),
        ),
        SizedBox(height: 50.h),
        Text.rich(
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 96.h,
            fontWeight: FontWeight.w700,
            height: 90 / 96,
            shadows: textShadow,
          ),
          const TextSpan(
            children: [
              TextSpan(
                text: 'Selfie. ',
                style: TextStyle(color: Color(0xFFf48395)),
              ),
              TextSpan(
                text: 'Edit.\n',
                style: TextStyle(color: Color(0xFFBA94DD)),
              ),
              TextSpan(
                text: 'Publish.',
                style: TextStyle(color: Color(0xFF46A0DF)),
              ),
            ],
          ),
        ),
        SizedBox(height: 50.h),
        ThemedButton.primary(
          title: 'SCAN NOW',
          onPressed: onScanButtonPressed,
        ),
        if (additionalWidget != null) ...[
          SizedBox(height: 24.h),
          additionalWidget!,
        ],
      ],
    );
  }
}
