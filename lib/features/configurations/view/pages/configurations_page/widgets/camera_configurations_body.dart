import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/camera_disconnected_message.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/camera_exposure_settings.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/camera_rotation_setting.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/section.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class CameraConfigurationsBody extends ConsumerWidget {
  const CameraConfigurationsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getCameraStatusProvider;
    final cameraStatus = isWebPlatform
        ? const _WebCameraConnectionStatus()
        : isLinuxPlatform
            ? AsyncValueWidget<String?>(
                value: ref.watch(linuxGPhoto2CameraModelProvider),
                refreshAction: () =>
                    ref.invalidate(linuxGPhoto2CameraModelProvider),
                data: (model) => model == null
                    ? const CameraDisconnectedMessage()
                    : _cameraName(model),
              )
            : AsyncValueWidget(
                value: ref.watch(provider),
                refreshAction: () => ref.invalidate(provider),
                skipLoadingOnRefresh: true,
                error: (error, _, defaultWidget) =>
                    error is NetworkFailure || error is ServerFailure
                        ? const CameraDisconnectedMessage()
                        : defaultWidget,
                data: (data) => _cameraName(data.camera.model),
              );

    return Column(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Section(
          title: 'Connected Camera',
          onRefreshPressed: isWebPlatform
              ? null
              : () {
                  if (isLinuxPlatform) {
                    ref.invalidate(linuxGPhoto2CameraModelProvider);
                  } else {
                    ref.invalidate(provider);
                  }
                },
          child: cameraStatus,
        ),
        const Section(
          title: 'Camera Rotation',
          child: CameraRotationSetting(),
        ),
        if (isLinuxPlatform ||
            (isWebPlatform && ref.watch(webGPhoto2CameraConnectedProvider)))
          const Section(
            title: 'Camera Image & Exposure Settings',
            child: CameraExposureSettings(),
          ),
      ],
    );
  }

  Widget _cameraName(String model) => Text(
        model,
        style: TextStyle(
          color: MyColors.mineSharft,
          fontWeight: FontWeight.w500,
          fontSize: 18.h,
        ),
      );
}

class _WebCameraConnectionStatus extends ConsumerStatefulWidget {
  const _WebCameraConnectionStatus();

  @override
  ConsumerState<_WebCameraConnectionStatus> createState() =>
      _WebCameraConnectionStatusState();
}

class _WebCameraConnectionStatusState
    extends ConsumerState<_WebCameraConnectionStatus> {
  bool _isUpdating = false;

  Future<void> _connectCamera() async {
    setState(() => _isUpdating = true);

    try {
      const camera = WebGPhoto2Camera();
      final connected = await camera.connect(requestUsbPicker: true);
      if (connected) {
        ref.read(webGPhoto2CameraConnectedProvider.notifier).state = true;
      }
    } catch (error, stackTrace) {
      debugPrint('[WebUSB camera] Connection failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not connect to the camera: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isConnected = ref.watch(webGPhoto2CameraConnectedProvider);
    return FilledButton.icon(
      onPressed: _isUpdating || isConnected ? null : _connectCamera,
      icon: _isUpdating
          ? SizedBox(
              width: 18.h,
              height: 18.h,
              child: const CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.photo_camera),
      label: Text(
        _isUpdating
            ? 'Connecting...'
            : isConnected
                ? 'Camera connected'
                : 'Connect to camera',
      ),
    );
  }
}
