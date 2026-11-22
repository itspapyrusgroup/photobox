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
  bool _isUpdatingWebPreview = false;
  Uint8List? _webPreviewBytes;
  Timer? _webPreviewTimer;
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
    _webPreviewTimer?.cancel();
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
      return const FullscreenProgressIndicator(text: 'Preparing Camera...');
    }

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: CameraPreview(camController),
    );
  }

  Widget _buildWebGPhoto2Camera() {
    final isConnected = ref.watch(webGPhoto2CameraConnectedProvider);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isConnected ? Icons.camera_alt : Icons.usb,
            color: Colors.white,
            size: 72,
          ),
          if (_webPreviewBytes != null)
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Image.memory(
                _webPreviewBytes!,
                height: 260,
                fit: BoxFit.contain,
              ),
            ),
          const SizedBox(height: 20),
          Text(
            isConnected
                ? 'DSLR camera connected'
                : 'Connect a DSLR camera over USB',
            style: const TextStyle(color: Colors.white, fontSize: 20),
          ),
          const SizedBox(height: 20),
          if (!isConnected)
            FilledButton.icon(
              onPressed: _isConnectingWebCamera ? null : _connectWebCamera,
              icon: _isConnectingWebCamera
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.usb),
              label: Text(
                _isConnectingWebCamera ? 'Connecting...' : 'Connect camera',
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _connectWebCamera() async {
    setState(() => _isConnectingWebCamera = true);
    try {
      await const WebGPhoto2Camera().connect();
      if (mounted) {
        ref.read(webGPhoto2CameraConnectedProvider.notifier).state = true;
        _webPreviewTimer = Timer.periodic(
          const Duration(seconds: 2),
          (_) => _updateWebPreview(),
        );
        _updateWebPreview();
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to connect camera: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isConnectingWebCamera = false);
    }
  }

  Future<void> _updateWebPreview() async {
    if (_isUpdatingWebPreview) return;
    _isUpdatingWebPreview = true;
    try {
      final bytes = await const WebGPhoto2Camera().capturePreview();
      if (mounted) setState(() => _webPreviewBytes = bytes);
    } catch (_) {
      // Some camera models only provide a preview after their first capture.
    } finally {
      _isUpdatingWebPreview = false;
    }
  }
}
