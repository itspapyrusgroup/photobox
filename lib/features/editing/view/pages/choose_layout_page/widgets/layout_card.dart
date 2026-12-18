import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/widgets/photobooth_canvas.dart';
import 'package:papyrusphotobox/core/widgets/selectable_box.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';

class LayoutCard extends StatelessWidget {
  const LayoutCard({
    super.key,
    required this.layout,
    this.isSelected = false,
    this.height,
  });

  final LayoutModel layout;
  final bool isSelected;

  /// Tinggi kartu; bawaan 160.h.
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SelectableBox(
      isSelected: isSelected,
      borderWidth: 2.h,
      child: DecoratedBox(
        decoration: BoxDecoration(boxShadow: boxShadow),
        child: SizedBox(
          height: height ?? 160.h,
          child: FittedBox(
            fit: BoxFit.contain,
            child: IgnorePointer(
              child: PhotoboothCanvas(
                layout: layout,
                showPlaceholder: true,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
