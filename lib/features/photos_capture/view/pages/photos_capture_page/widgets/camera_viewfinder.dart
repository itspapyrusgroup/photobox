import 'dart:async';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraViewfinder extends ConsumerStatefulWidget {
  const CameraViewfinder({super.key});

  @override
  ConsumerState<CameraViewfinder> createState() => _CameraViewfinderState();
}

class _CameraViewfinderState extends ConsumerState<CameraViewfinder>
    with WidgetsBindingObserver {
  bool _isConnectingWebCamera = false;
  bool _webPreviewIsRunning = false;
  Uint8List? _webPreviewBytes;
  // CameraController? _controller;
  // final List<File> _capturedImages = [];
  // bool _isCameraInitialized = false;
  // final String _storagePath = '';
  // final List<CameraDescription> _cameras = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeApp();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _webPreviewIsRunning = false;
    // ref.read(photosCaptureViewmodelProvider.notifier).disposeCamera();
    super.dispose();
  }

  // @override
  // void didChangeAppLifecycleState(AppLifecycleState state) {
  //   if (state == AppLifecycleState.resumed &&
  //       ref.read(photosCaptureViewmodelProvider).camController != null) {
  //     ref.read(photosCaptureViewmodelProvider.notifier).initCamera();
  //   }
  // }

  Future<void> _initializeApp() async {
    if (isWebPlatform) return;
    // final isInitialized = ref
    //         .read(photosCaptureViewmodelProvider.)
    //         .camController
    //         ?.value
    //         .isInitialized ==
    //     true;

    // if (isInitialized) {
    //   ref.read(photosCaptureViewmodelProvider.notifier).disposeCamera();
    //   // _isCameraInitialized = false;
    // }

    await _requestPermissions();
    await _initializeCamera();
  }

  Future<void> _requestPermissions() async {
    if (isMobilePlatform) {
      final status = await Permission.camera.request();
      if (!status.isGranted) {
        throw Exception('Permissions not granted');
      }
    }
  }

  Future<void> _initializeCamera() async {
    await ref.read(photosCaptureViewmodelProvider.notifier).initCamera();
  }

  // void _showError(String message) {
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(content: Text(message), backgroundColor: Colors.red),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    if (isWebPlatform) return _buildWebGPhoto2Camera();
    // final canCapture = ref.watch(
    //   photosCaptureViewmodelProvider.select((v) => !v.isPhotosQuotaReached),
    // );

    // ref.listen(
    //   photosCaptureViewmodelProvider.select((v) => v.remainingCaptureSeconds),
    //   (_, remainingCaptureSeconds) {
    //     if (canCapture && remainingCaptureSeconds == 0) {
    //       _takePhoto();
    //     }
    //   },
    // );
    final camController = ref
        .watch(photosCaptureViewmodelProvider.select((v) => v.camController));
    final isCameraInitialized = ref.watch(photosCaptureViewmodelProvider
        .select((v) => v.camController?.value.isInitialized == true));
    final aspectRatio =
        isCameraInitialized ? camController?.value.aspectRatio : null;

    // print('camController != null: ${camController != null}');
    // print('isCameraInitialized: $isCameraInitialized');
    // print('aspectRatio: $aspectRatio');

    final isReady =
        camController != null && isCameraInitialized && aspectRatio != null;

    // print('isReady: $isReady');

    if (!isReady) {
      return const FullscreenProgressIndicator(text: 'Menyiapkan kamera...');
    }

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: CameraPreview(camController),
    );
  }

  Widget _buildWebGPhoto2Camera() {
    final isConnected = ref.watch(webGPhoto2CameraConnectedProvider);
    ref.listen(webGPhoto2CameraConnectedProvider, (_, isConnected) {
      if (isConnected) {
        _startWebPreview();
      } else {
        _webPreviewIsRunning = false;
        _webPreviewBytes = null;
      }
    });
    if (isConnected) _startWebPreview();

    return ColoredBox(
      color: Colors.black,
      child: isConnected
          ? _webPreviewBytes == null
              ? const SizedBox.expand()
              : Image.memory(
                  _webPreviewBytes!,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                )
          : Center(
              child: FilledButton.icon(
                onPressed: _isConnectingWebCamera ? null : _connectWebCamera,
                icon: _isConnectingWebCamera
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.usb),
                label: Text(
                  _isConnectingWebCamera ? 'Menyambungkan...' : 'Sambungkan kamera',
                ),
              ),
            ),
    );
  }

  Future<void> _connectWebCamera() async {
    setState(() => _isConnectingWebCamera = true);
    try {
      const camera = WebGPhoto2Camera();
      await camera.connect();
      if (mounted) {
        ref.read(webGPhoto2CameraConnectedProvider.notifier).state = true;
      }
    } catch (error, stackTrace) {
      debugPrint('[WebUSB camera] Connection failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyambungkan kamera: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isConnectingWebCamera = false);
    }
  }

  void _startWebPreview() {
    if (_webPreviewIsRunning) return;
    _webPreviewIsRunning = true;
    unawaited(_updateWebPreviewContinuously());
  }

  Future<void> _updateWebPreviewContinuously() async {
    while (_webPreviewIsRunning && mounted) {
      try {
        final bytes = await const WebGPhoto2Camera().capturePreview();
        if (mounted &&
            _webPreviewIsRunning &&
            ref.read(webGPhoto2CameraConnectedProvider)) {
          setState(() => _webPreviewBytes = bytes);
        }
      } catch (_) {
        // Avoid a tight retry loop if the camera temporarily has no preview.
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    }
  }
}
