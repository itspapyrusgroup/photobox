import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class Section extends StatelessWidget {
  const Section({
    super.key,
    this.onRefreshPressed,
    required this.title,
    required this.child,
  });

  final VoidCallback? onRefreshPressed;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(boxShadow: boxShadow, color: MyColors.white),
      child: Padding(
        padding: const EdgeInsets.all(30).h,
        child: Column(
          spacing: 30.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              spacing: 15.h,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: MyColors.mineSharft,
                    fontWeight: FontWeight.w500,
                    fontSize: 28.h,
                  ),
                ),
                if (onRefreshPressed != null)
                  Pressable(
                    onTap: onRefreshPressed,
                    slop: const EdgeInsets.all(15).h,
                    child: Icon(
                      Icons.refresh,
                      size: 28.h,
                      color: MyColors.mineSharft,
                    ),
                  ),
              ],
            ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
