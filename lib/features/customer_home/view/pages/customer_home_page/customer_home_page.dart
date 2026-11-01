import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator_with_branch_info.dart';
import 'package:papyrusphotobox/core/widgets/menu_list_dialog.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/customer_home/view/pages/customer_home_page/widgets/content.dart';
import 'package:papyrusphotobox/features/customer_home/view/pages/customer_home_page/widgets/vertical_sliding_image.dart';

class CustomerHomePage extends ConsumerWidget {
  const CustomerHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLandscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;

    final isBranchLoaded =
        ref.watch(branchNotifierProvider.select((v) => v != null));

    return Stack(
      children: [
        Positioned.fill(
          child: PageWrapper(
            child: !isBranchLoaded
                ? const FullscreenProgressIndicatorWithBranchInfo()
                : Row(
                    spacing: 50.h,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: isLandscape
                              ? const EdgeInsets.only(left: 85).h
                              : const EdgeInsets.symmetric(horizontal: 85).h,
                          child: const Center(
                            child: Content(),
                          ),
                        ),
                      ),
                      if (isLandscape)
                        Padding(
                          padding: EdgeInsets.only(right: 30.h),
                          child: const VerticalSlidingImage(),
                        ),
                    ],
                  ),
          ),
        ),
        Positioned(
          bottom: 40.h,
          left: 40.h,
          child: Pressable(
            onTap: () => showMenuListDialog(context),
            slop: const EdgeInsets.all(15).h,
            child: Icon(CupertinoIcons.gear, size: 40.h),
          ),
        ),
      ],
    );
  }
}
