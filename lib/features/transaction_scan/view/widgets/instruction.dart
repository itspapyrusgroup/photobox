import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/utils/fullscreen.dart';
import 'package:papyrusphotobox/core/widgets/menu_list_dialog.dart';
import 'package:papyrusphotobox/core/widgets/multi_gesture_button.dart';
import 'package:papyrusphotobox/core/widgets/studio/build_label.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
import 'package:papyrusphotobox/core/widgets/studio/paper_logo.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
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
    // Landscape memakai skala tinggi; portrait (booth CCTV ±1080x1920) memakai skala lebar agar tidak raksasa.
    final u = studioUnit(context);
    final portrait = isPortraitScreen(context);
    final width = MediaQuery.sizeOf(context).width;

    final buttonPadding =
        EdgeInsets.symmetric(horizontal: 44 * u, vertical: 22 * u);
    final buttonText = TextStyle(fontSize: 24 * u);

    final primary = EntranceAnimation(
      delay: const Duration(milliseconds: 750),
      fromScale: 0.85,
      child: PulseRing(
        child: ThemedButton.primary(
          title: 'Ketik kode',
          onPressed: onTypeCodePressed ?? onScanButtonPressed,
          padding: buttonPadding,
          overrideTextStyle: buttonText,
          iconBuilder: (_, __, color) =>
              Icon(Icons.dialpad_rounded, size: 30 * u, color: color),
        ),
      ),
    );
    final secondary = EntranceAnimation(
      delay: const Duration(milliseconds: 900),
      fromScale: 0.85,
      child: ThemedButton.secondary(
        title: 'Scan QR dari WhatsApp',
        onPressed: onScanButtonPressed,
        padding: buttonPadding,
        overrideTextStyle: buttonText,
        iconBuilder: (_, __, color) =>
            Icon(Icons.qr_code_scanner_rounded, size: 30 * u, color: color),
      ),
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: portrait ? 36 * u : 0.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MultiGestureButton(
            onRapidTaps: toggleFullscreen,
            onLongPress: () => showMenuListDialog(context),
            child: EntranceAnimation(
              child: PaperLogo(tileHeight: 52 * u * (portrait ? 1.4 : 1)),
            ),
          ),
          SizedBox(height: 50 * u),
          EntranceAnimation(
            delay: const Duration(milliseconds: 250),
            offsetY: 40,
            fromScale: 0.92,
            child: Text(
              'Masukkan kode\ndari WhatsApp',
              textAlign: TextAlign.center,
              style: StudioText.display(80 * u),
            ),
          ),
          SizedBox(height: 20 * u),
          EntranceAnimation(
            delay: const Duration(milliseconds: 500),
            child: Text(
              'Kode transaksi (contoh: CR931793) dikirim ke WhatsApp setelah kamu bayar.',
              textAlign: TextAlign.center,
              style: StudioText.body(22 * u),
            ),
          ),
          SizedBox(height: 44 * u),
          if (portrait)
            // Portrait: dua tombol ditumpuk dengan lebar sama.
            Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 18 * u,
              children: [
                for (final button in [primary, secondary])
                  SizedBox(width: math.min(width * 0.84, 820), child: button),
              ],
            )
          else
            Wrap(
              spacing: 20 * u,
              runSpacing: 16 * u,
              alignment: WrapAlignment.center,
              children: [primary, secondary],
            ),
          if (additionalWidget != null) ...[
            SizedBox(height: 24 * u),
            additionalWidget!,
          ],
          SizedBox(height: 28 * u),
          const BuildLabel(),
        ],
      ),
    );
  }
}
