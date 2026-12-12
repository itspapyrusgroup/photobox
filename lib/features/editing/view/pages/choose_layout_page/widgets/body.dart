import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/canvas_view.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/canvas_photo_settings.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/layout_list.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/photo_list.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class Body extends ConsumerWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenWidth = MediaQuery.sizeOf(context).width.h;
    final shouldShowCanvasPhotoSettings = ref.watch(editingViewmodelProvider
        .select((v) => v.ui.selectedCanvasPhoto != null));

    return Row(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LimitedBox(
          maxWidth: screenWidth / 3,
          child: const CanvasView(
            showBackground: false,
            showPlaceholder: true,
            showStickers: false,
            enablePhotoSetting: true,
            enablePhotoRemove: true,
          ),
        ),
        if (shouldShowCanvasPhotoSettings)
          SizedBox(width: 300.h, child: const CanvasPhotoSettings()),
        Expanded(
          child: Column(
            spacing: 15.h,
            children: [
              const LayoutList(),
              const Expanded(child: PhotoList()),
            ],
          ),
        ),
      ],
    );
  }
}
