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
                'Saving canvas...',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.lightWisteria,
                  fontSize: 48.h,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Expanded(child: CanvasListCapturer()),
            ],
          ),
        ),
      ),
    );
  }
}
