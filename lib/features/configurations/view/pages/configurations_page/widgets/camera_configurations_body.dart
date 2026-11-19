import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/camera_disconnected_message.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/camera_rotation_setting.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/section.dart';

class CameraConfigurationsBody extends ConsumerWidget {
  const CameraConfigurationsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getCameraStatusProvider;

    return Column(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Section(
          title: 'Connected Camera',
          onRefreshPressed: () => ref.refresh(provider.future),
          child: AsyncValueWidget(
            value: ref.watch(provider),
            refreshAction: () => ref.invalidate(provider),
            skipLoadingOnRefresh: true,
            error: (error, _, defaultWidget) =>
                error is NetworkFailure || error is ServerFailure
                ? const CameraDisconnectedMessage()
                : defaultWidget,
            data: (data) => Text(
              data.camera.model,
              style: TextStyle(
                color: MyColors.mineSharft,
                fontWeight: FontWeight.w500,
                fontSize: 18.h,
              ),
            ),
          ),
        ),
        const Section(
          title: 'Camera Rotation',
          child: CameraRotationSetting(),
        ),
      ],
    );
  }
}
