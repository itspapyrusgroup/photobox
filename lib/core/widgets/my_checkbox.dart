import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';

class MyCheckbox extends StatelessWidget {
  const MyCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.child,
  });

  final bool value;
  final void Function(bool? value)? onChanged;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5.h,
      children: [
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 250),
          firstChild: SvgPicture.asset(
            SvgAssets.checkboxChecked,
            width: 30.h,
          ),
          secondChild: SvgPicture.asset(
            SvgAssets.checkboxUnchecked,
            width: 30.h,
          ),
          crossFadeState:
              value ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        ),
        if (child != null) child!,
      ],
    );
  }
}
