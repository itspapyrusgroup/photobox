import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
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
        child: Padding(
          padding: const EdgeInsets.fromLTRB(30, 30, 30, 0).h,
          child: Row(
            spacing: 15.h,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.arrow_back_rounded,
                size: 32.h,
                color: MyColors.jumbo,
              ),
              Text(
                'BACK',
                style: TextStyle(
                  color: MyColors.jumbo,
                  fontWeight: FontWeight.w500,
                  fontSize: 18.h,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
