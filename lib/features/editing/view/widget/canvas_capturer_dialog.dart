import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/canvas_list_capturer.dart';

Future<void> showCanvasCapturerDialog({
  required BuildContext context,
}) async {
  await showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Theme.of(context).dialogTheme.barrierColor ?? Colors.black54,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (_, __, ___) => const CanvasCapturerDialog(),
  );
}

class CanvasCapturerDialog extends StatelessWidget {
  const CanvasCapturerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width.h,
      height: MediaQuery.sizeOf(context).height.h,
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.all(50).h,
          padding: const EdgeInsets.all(30).h,
          decoration: BoxDecoration(
            borderRadius: radiiMedium,
            color: Colors.white,
          ),
          child: Column(
            spacing: 30.h,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Menyimpan hasil edit...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.lightWisteria,
                  fontSize: 48.h,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Expanded(
                child: Row(
                  spacing: 30,
                  children: [
                    Expanded(
                      flex: 1,
                      child: CanvasListCapturer(),
                    ),
                    Expanded(
                      flex: 2,
                      child: _CanvasSavingAnimation(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CanvasSavingAnimation extends StatelessWidget {
  const _CanvasSavingAnimation();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox.square(
            dimension: 112.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  strokeWidth: 5.h,
                  color: MyColors.lightWisteria,
                  backgroundColor: MyColors.lightWisteria.withValues(alpha: .15),
                ),
                Icon(
                  Icons.photo_library_outlined,
                  size: 48.h,
                  color: MyColors.lightWisteria,
                ),
              ],
            ),
          ),
          SizedBox(height: 28.h),
          Text(
            'Menyiapkan fotomu...',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.lightWisteria,
              fontSize: 28.h,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'Tunggu sebentar, hasil edit sedang disimpan.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.oldLavender,
              fontSize: 18.h,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
