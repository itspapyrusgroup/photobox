import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/reconnect_camera_button.dart';

class CameraDisconnectedMessage extends ConsumerWidget {
  const CameraDisconnectedMessage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        spacing: 15.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          const ErrorMessage(message: 'Camera disconnected.'),
          ReconnectCameraButton(
            onTap: () =>
                ref.read(reconnectCameraViewmodelProvider.notifier).reconnect(),
            isRefreshing: ref.watch(reconnectCameraViewmodelProvider).isLoading,
          ),
        ],
      ),
    );
  }
}
