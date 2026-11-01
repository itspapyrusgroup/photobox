import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class ToggleButton extends StatelessWidget {
  const ToggleButton({
    super.key,
    required this.title,
    this.onTap,
    this.isActive = false,
  });

  final String title;
  final void Function()? onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final accentColor = MyColors.lightWisteria;
    final baseColor = MyColors.white;

    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8).h,
        decoration: BoxDecoration(
          color: isActive ? accentColor : baseColor,
          border: Border.all(
            color: accentColor,
            width: 1.5.h,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? baseColor : accentColor,
            fontSize: 16.h,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
