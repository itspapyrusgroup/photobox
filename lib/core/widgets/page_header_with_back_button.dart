import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';

class PageHeaderWithBackButton extends StatelessWidget {
  const PageHeaderWithBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        onTap: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.goNamed(AppPaths.customerHome.path);
          }
        },
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(30, 30, 30, 0).h,
          // Pil terang bergaris tinta: terbaca di latar kertas maupun di atas tampilan kamera.
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12).h,
            decoration: BoxDecoration(
              color: StudioColors.paper,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: StudioColors.ink, width: 1.5),
            ),
            child: Row(
              spacing: 10.h,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.arrow_back_rounded,
                  size: 28.h,
                  color: StudioColors.ink,
                ),
                Text(
                  'Kembali',
                  style: TextStyle(
                    color: StudioColors.ink,
                    fontWeight: FontWeight.w700,
                    fontSize: 18.h,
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
