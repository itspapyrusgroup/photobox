import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/canvas_view.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_selector.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width.h;

    return Row(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LimitedBox(
          maxWidth: screenWidth / 3,
          child: const CanvasView(),
        ),
        const Expanded(child: StickerSelector()),
      ],
    );
  }
}
