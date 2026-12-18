import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/utils/fullscreen.dart';
import 'package:papyrusphotobox/core/widgets/menu_list_dialog.dart';
import 'package:papyrusphotobox/core/widgets/multi_gesture_button.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';

class Instruction extends ConsumerWidget {
  const Instruction({
    super.key,
    this.onScanButtonPressed,
    this.additionalWidget,
  });

  final void Function()? onScanButtonPressed;
  final Widget? additionalWidget;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final homeTheme = ref.watch(homeThemeProvider(branchId)).valueOrNull ??
        HomeTheme.defaults;
    final theme = homeTheme.forPage('home');
    final imageHeaders =
        ref.watch(requiredHttpHeadersProvider).valueOrNull ?? const {};
    final logo = homeTheme.logoUrl.isEmpty
        ? Image.asset(ImageAssets.papyrusLogoWide, height: 60.h)
        : Image.network(
            homeTheme.logoUrl,
            height: 60.h,
            headers: imageHeaders,
            errorBuilder: (_, __, ___) =>
                Image.asset(ImageAssets.papyrusLogoWide, height: 60.h),
          );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MultiGestureButton(
          onRapidTaps: toggleFullscreen,
          onLongPress: () => showMenuListDialog(context),
          child: logo,
        ),
        SizedBox(height: 50.h),
        Text.rich(
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 96.h,
            fontWeight: FontWeight.w700,
            height: 90 / 96,
            shadows: textShadow,
          ),
          TextSpan(
            children: [
              TextSpan(
                text: 'Selfie. ',
                style: TextStyle(
                  color: theme.headlineSelfie,
                ),
              ),
              TextSpan(
                text: 'Edit.\n',
                style: TextStyle(
                  color: theme.headlineEdit,
                ),
              ),
              TextSpan(
                text: 'Publish.',
                style: TextStyle(
                  color: theme.headlinePublish,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 50.h),
        ThemedButton.primary(
          title: 'SCAN NOW',
          onPressed: onScanButtonPressed,
          overrideEnabledBackgroundColor: theme.button,
          overrideTextStyle: TextStyle(color: theme.buttonText),
        ),
        if (additionalWidget != null) ...[
          SizedBox(height: 24.h),
          additionalWidget!,
        ],
      ],
    );
  }
}
