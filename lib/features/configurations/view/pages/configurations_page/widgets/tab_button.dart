import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class TabButton extends StatelessWidget {
  const TabButton({
    super.key,
    this.onTap,
    required this.icon,
    required this.title,
    this.isActive = false,
    this.liteMode = false,
  });

  final void Function()? onTap;
  final IconData icon;
  final String title;
  final bool isActive;
  final bool liteMode;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: SizedBox(
        width: liteMode ? null : 300.h,
        child: DecoratedBox(
          decoration: isActive
              ? BoxDecoration(
                  borderRadius: radiiSmall,
                  boxShadow: boxShadow,
                  color: MyColors.white,
                )
              : const BoxDecoration(),
          child: Padding(
            padding: liteMode
                ? const EdgeInsets.all(15).h
                : const EdgeInsets.symmetric(horizontal: 40, vertical: 30).h,
            child: Row(
              spacing: 15.h,
              children: [
                Icon(icon, size: 30.h, color: Colors.black),
                if (!liteMode)
                  Text(
                    title,
                    style: TextStyle(
                      color: MyColors.mineSharft,
                      fontWeight: FontWeight.w500,
                      fontSize: 20.h,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
