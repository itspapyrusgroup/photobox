import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/canvas_view.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_selector.dart';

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
          child: const CanvasView(showStickers: false),
        ),
        const Expanded(child: BackgroundSelector()),
      ],
    );
  }
}
