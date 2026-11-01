import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

enum RotationDirection { clockwise, counterClockwise }

class RotateButton extends StatelessWidget {
  const RotateButton({
    super.key,
    required this.direction,
  });

  final RotationDirection direction;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: MyColors.mineSharft, width: 1.h),
        borderRadius: radiiSmall,
      ),
      child: Padding(
        padding: const EdgeInsets.all(15).h,
        child: Icon(
          direction == RotationDirection.clockwise
              ? Icons.rotate_right
              : Icons.rotate_left,
          size: 28.h,
          color: MyColors.mineSharft,
        ),
      ),
    );
  }
}
