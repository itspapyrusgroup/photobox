import 'dart:math' show pi;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/rotate_button.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_viewfinder.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/dedicated_camera_viewfinder.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/linux_gphoto2_viewfinder.dart';

class CameraRotationSetting extends ConsumerWidget {
  const CameraRotationSetting({super.key});

  void _onCameraRotationChanged(WidgetRef ref, int rotationDegrees) {
    ref.read(configurationsViewmodelProvider.notifier).setCameraRotation(
          CameraRotation.fromDegrees(rotationDegrees % 360) ??
              CameraRotation.deg0,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rotationDegrees = ref.watch(configurationsViewmodelProvider
        .select((s) => s.cameraRotation.degrees));
    final isGPhoto2CameraAvailable = isLinuxPlatform &&
        ref.watch(
          linuxGPhoto2CameraModelProvider.select(
            (status) => status.valueOrNull != null,
          ),
        );
    final isCameraAvailable = isWebPlatform
        ? ref.watch(webGPhoto2CameraConnectedProvider)
        : isWindowsPlatform
            ? ref.watch(edsdkCameraConnectedProvider)
            : isLinuxPlatform
                ? isGPhoto2CameraAvailable
                : ref.watch(getCameraStatusProvider.select((v) => v is AsyncData));

    return Column(
      spacing: 15.h,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final previewWidth = constraints.maxWidth;
            return SizedBox(
              width: previewWidth,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: isCameraAvailable
                    ? isWebPlatform || isWindowsPlatform
                        ? const CameraViewfinder()
                        : isLinuxPlatform
                            ? const LinuxGPhoto2Viewfinder()
                            : const DedicatedCameraViewfinder()
                    : Center(
                        child: Transform.rotate(
                          angle: rotationDegrees * (pi / 180),
                          child: Icon(
                            Icons.photo_camera_back,
                            size: previewWidth * 0.3,
                            color: MyColors.mineSharft,
                          ),
                        ),
                      ),
              ),
            );
          },
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Pressable(
              onTap: () => _onCameraRotationChanged(ref, rotationDegrees - 90),
              child: const RotateButton(
                direction: RotationDirection.counterClockwise,
              ),
            ),
            SizedBox(
              width: 100.h,
              child: Text(
                '$rotationDegrees°',
                textAlign: TextAlign.center,
                style: TextStyle(color: MyColors.mineSharft, fontSize: 28.h),
              ),
            ),
            Pressable(
              onTap: () => _onCameraRotationChanged(ref, rotationDegrees + 90),
              child: const RotateButton(
                direction: RotationDirection.clockwise,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
