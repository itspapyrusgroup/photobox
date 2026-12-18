import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';

class UploadingDialog extends StatelessWidget {
  const UploadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black.withValues(alpha: .2),
      child: SimpleDialog(
        titlePadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.zero,
        elevation: 0,
        backgroundColor: Colors.transparent,
        children: [
          SizedBox(
            width: 640.h,
            child: MyCard(
              padding: const EdgeInsets.symmetric(
                horizontal: 125.5,
                vertical: 50,
              ).h,
              child: const FullscreenProgressIndicator(
                text: 'Menyimpan hasil editmu, sebentar ya...',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
