import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/studio/paper_logo.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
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
          child: const PaperLogo(),
        ),
        SizedBox(height: 50.h),
        Text(
          'Masukkan kode\ndari WhatsApp',
          textAlign: TextAlign.center,
          style: StudioText.display(80.h),
        ),
        SizedBox(height: 20.h),
        Text(
          'Kode transaksi (contoh: CR931793) dikirim ke WhatsApp setelah kamu bayar.',
          textAlign: TextAlign.center,
          style: StudioText.body(22.h),
        ),
        SizedBox(height: 44.h),
        ThemedButton.primary(
          title: 'Scan QR atau ketik kode',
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
