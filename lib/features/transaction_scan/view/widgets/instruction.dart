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
    this.onTypeCodePressed,
    this.additionalWidget,
  });

  final void Function()? onScanButtonPressed;

  /// Langsung ke papan angka kode transaksi (tanpa lewat kamera scan).
  final void Function()? onTypeCodePressed;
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
        Wrap(
          spacing: 20.h,
          runSpacing: 16.h,
          alignment: WrapAlignment.center,
          children: [
            ThemedButton.primary(
              title: 'Ketik kode',
              onPressed: onTypeCodePressed ?? onScanButtonPressed,
              iconBuilder: (_, size, color) =>
                  Icon(Icons.dialpad_rounded, size: size, color: color),
            ),
            ThemedButton.secondary(
              title: 'Scan QR dari WhatsApp',
              onPressed: onScanButtonPressed,
              iconBuilder: (_, size, color) =>
                  Icon(Icons.qr_code_scanner_rounded, size: size, color: color),
            ),
          ],
        ),
        if (additionalWidget != null) ...[
          SizedBox(height: 24.h),
          additionalWidget!,
        ],
      ],
    );
  }
}
