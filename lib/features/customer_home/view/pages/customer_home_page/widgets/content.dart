import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/fullscreen.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/menu_list_dialog.dart';
import 'package:papyrusphotobox/core/widgets/multi_gesture_button.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/customer_home/view/pages/customer_home_page/widgets/headline.dart';

class Content extends ConsumerWidget {
  const Content({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMobile = isCustomerPlatform;
    final isDesktop = isDesktopFlowPlatform;
    final directOrder = ref.watch(deviceConfigurationsNotifierProvider
        .select((v) => v.serviceType?.directOrder ?? false));
    final isDev = Env.APP_ENV == 'development';

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MultiGestureButton(
          onRapidTaps: toggleFullscreen,
          onLongPress: () => showMenuListDialog(context),
          child: Image.asset(ImageAssets.papyrusLogoWide, height: 60.h),
        ),
        SizedBox(height: 50.h),
        const Headline(),
        SizedBox(height: 50.h),
        Column(
          spacing: 15.h,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isMobile || directOrder || isDev)
              ThemedButton.primary(
                onPressed: () => context.pushNamed(AppPaths.chooseProduct.path),
                title: 'ORDER NOW',
              ),
            if (isDesktop)
              ThemedButton.secondary(
                onPressed: () =>
                    context.pushNamed(AppPaths.prePhotosCaptureQrCodeScan.path),
                title: 'TAKE PHOTOS NOW',
              ),
            if (isMobile || isDev)
              ThemedButton.secondary(
                onPressed: () =>
                    context.pushNamed(AppPaths.preEditingQrCodeScan.path),
                title: 'EDIT NOW',
              ),
          ],
        ),
      ],
    );
  }
}
