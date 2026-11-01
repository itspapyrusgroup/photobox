import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';

class FullscreenProgressIndicatorWithBranchInfo extends ConsumerWidget {
  const FullscreenProgressIndicatorWithBranchInfo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchName =
        ref.watch(branchNotifierProvider.select((v) => v?.branchName));

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Howdy,',
            style: TextStyle(
              color: MyColors.oldLavender,
              fontWeight: FontWeight.w300,
              fontSize: 24.h,
              height: 35 / 24,
              shadows: textShadow,
            ),
          ),
          SizedBox(height: 24.h),
          Text.rich(
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 64.h,
              fontWeight: FontWeight.w700,
              shadows: textShadow,
            ),
            TextSpan(
              children: [
                const TextSpan(
                  text: 'Papyrus Photo\n',
                  style: TextStyle(color: Color(0xFFf48395)),
                ),
                TextSpan(
                  text: branchName ?? "",
                  style: const TextStyle(color: Color(0xFFBA94DD)),
                ),
              ],
            ),
          ),
          SizedBox(height: 80.h),
          InlineProgressIndicator(size: 100.h),
          SizedBox(height: 30.h),
          Text(
            'Preparation ...',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: MyColors.bandicoot,
              fontWeight: FontWeight.w500,
              fontSize: 20.h,
            ),
          ),
        ],
      ),
    );
  }
}
