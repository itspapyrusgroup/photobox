import 'dart:io';
import 'dart:math' show pi;

import 'package:flutter/material.dart';
import 'package:flutter_mjpeg/flutter_mjpeg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_http_server.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class LinuxGPhoto2Viewfinder extends ConsumerStatefulWidget {
  const LinuxGPhoto2Viewfinder({super.key});

  @override
  ConsumerState<LinuxGPhoto2Viewfinder> createState() =>
      _LinuxGPhoto2ViewfinderState();
}

class _LinuxGPhoto2ViewfinderState
    extends ConsumerState<LinuxGPhoto2Viewfinder> {
  final _camera = const LinuxGPhoto2Camera();

  @override
  void dispose() {
    _closeCamera();
    super.dispose();
  }

  Future<void> _closeCamera() async {
    try {
      await _camera.close();
    } on HttpException catch (error) {
      debugPrint('[LinuxGPhoto2Viewfinder] Failed to close camera: $error');
    } on SocketException catch (error) {
      debugPrint(
        '[LinuxGPhoto2Viewfinder] Camera HTTP service unavailable: $error',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCapturing = ref.watch(
      photosCaptureViewmodelProvider.select((state) => state.isCapturing),
    );
    final isPreviewing = ref.watch(
      photosCaptureViewmodelProvider.select((state) => state.isPreviewing),
    );
    final rotationDegrees = ref.watch(
      configurationsViewmodelProvider.select(
        (state) => state.cameraRotation.degrees,
      ),
    );

    return Center(
      child: Transform.rotate(
        angle: rotationDegrees * (pi / 180),
        child: Mjpeg(
          stream: 'http://127.0.0.1:${LinuxGPhoto2HttpServer.port}/stream',
          cacheWidth: 960,
          // Keep libgphoto2 idle while the captured photo is being decoded
          // and shown; liveview frames would compete for USB and CPU time.
          isLive: !isCapturing && !isPreviewing,
          fit: BoxFit.contain,
          loading: (_) => const FullscreenProgressIndicator(
            text: 'Menyiapkan tampilan kamera...',
          ),
          error: (context, error, stackTrace) {
            debugPrint('[LinuxGPhoto2Viewfinder] $error');
            return ErrorMessage(
              message: 'Tampilan kamera gagal: $error',
            );
          },
        ),
      ),
    );
  }
}
