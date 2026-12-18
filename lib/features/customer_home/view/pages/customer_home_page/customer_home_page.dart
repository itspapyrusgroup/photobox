import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator_with_branch_info.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';
import 'package:papyrusphotobox/features/customer_home/view/pages/customer_home_page/widgets/content.dart';
import 'package:papyrusphotobox/features/customer_home/view/pages/customer_home_page/widgets/vertical_sliding_image.dart';
import 'package:papyrusphotobox/features/customer_home/view/widgets/home_theme_images_overlay.dart';

class CustomerHomePage extends ConsumerWidget {
  const CustomerHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLandscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final homeTheme = ref.watch(homeThemeProvider(branchId)).valueOrNull ??
        HomeTheme.defaults;
    final isBranchLoaded =
        ref.watch(branchNotifierProvider.select((v) => v != null));

    return Stack(
      children: [
        Positioned.fill(
          child: PageWrapper(
            backgroundColor: homeTheme.background,
            gradientColor: homeTheme.backgroundGradientColor,
            gradientRange: homeTheme.backgroundGradientRange,
            gradientAngle: 135,
            overlay: isBranchLoaded
                ? HomeThemeImagesOverlay(imagesOverride: homeTheme.images)
                : null,
            child: !isBranchLoaded
                ? const FullscreenProgressIndicatorWithBranchInfo()
                : Stack(
                    children: [
                      Row(
                        spacing: 50.h,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: isLandscape
                                  ? const EdgeInsets.only(left: 85).h
                                  : const EdgeInsets.symmetric(horizontal: 85)
                                      .h,
                              child: Center(
                                child: Content(theme: homeTheme),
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
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
