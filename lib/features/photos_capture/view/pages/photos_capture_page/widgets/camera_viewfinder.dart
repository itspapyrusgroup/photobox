import 'dart:async';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/camera/windows_edsdk_camera.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraViewfinder extends ConsumerStatefulWidget {
  const CameraViewfinder({super.key});

  @override
  ConsumerState<CameraViewfinder> createState() => _CameraViewfinderState();
}

class _CameraViewfinderState extends ConsumerState<CameraViewfinder>
    with WidgetsBindingObserver {
  bool _isConnectingWebCamera = false;
  bool _isConnectingWindowsCamera = false;
  bool _webPreviewIsRunning = false;
  int _webPreviewGeneration = 0;
  Uint8List? _webPreviewBytes;
  String? _webCameraError;
  String? _windowsCameraError;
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
    if (isWebPlatform) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !ref.read(webGPhoto2CameraConnectedProvider)) {
          unawaited(_connectWebCamera());
        }
      });
    }
    if (isWindowsPlatform) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !ref.read(windowsEdsdkCameraConnectedProvider)) {
          unawaited(_connectWindowsCamera());
        }
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopWebPreview();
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
    if (isWebPlatform || isWindowsPlatform) return;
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
    if (isWindowsPlatform) return _buildWindowsEdsdkCamera();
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

  Widget _buildWindowsEdsdkCamera() {
    final isConnected = ref.watch(windowsEdsdkCameraConnectedProvider);
    final isCameraBusy = ref.watch(photosCaptureViewmodelProvider.select(
      (state) => state.isCapturing || state.isPreviewing,
    ));
    ref.listen(windowsEdsdkCameraConnectedProvider, (_, connected) {
      if (connected && !isCameraBusy) {
        _startWindowsPreview();
      } else {
        _stopWebPreview();
        if (!connected) _webPreviewBytes = null;
      }
    });
    if (isConnected && !isCameraBusy) {
      _startWindowsPreview();
    } else {
      _stopWebPreview();
    }

    return ColoredBox(
      color: Colors.black,
      child: isConnected
          ? _webPreviewBytes == null
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                )
              : Image.memory(
                  _webPreviewBytes!,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                )
          : Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isConnectingWindowsCamera)
                    const CircularProgressIndicator(color: Colors.white)
                  else
                    FilledButton.icon(
                      onPressed: _connectWindowsCamera,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Hubungkan kamera Canon'),
                    ),
                  if (_isConnectingWindowsCamera) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Menyambungkan kamera Canon...',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                  if (_windowsCameraError != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _windowsCameraError!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Future<void> _connectWindowsCamera() async {
    if (_isConnectingWindowsCamera) return;
    setState(() => _isConnectingWindowsCamera = true);
    try {
      await const WindowsEdsdkCamera().connect();
      if (mounted) {
        ref.read(windowsEdsdkCameraConnectedProvider.notifier).state = true;
      }
    } catch (error, stackTrace) {
      debugPrint('[Canon EDSDK] Connection failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) setState(() => _windowsCameraError = '$error');
    } finally {
      if (mounted) setState(() => _isConnectingWindowsCamera = false);
    }
  }

  Widget _buildWebGPhoto2Camera() {
    final isConnected = ref.watch(webGPhoto2CameraConnectedProvider);
    final isCameraBusy = ref.watch(photosCaptureViewmodelProvider.select(
      (state) => state.isCapturing || state.isPreviewing,
    ));
    ref.listen(webGPhoto2CameraConnectedProvider, (_, isConnected) {
      if (isConnected) {
        if (!isCameraBusy) _startWebPreview();
      } else {
        _stopWebPreview();
        _webPreviewBytes = null;
      }
    });
    if (isConnected && !isCameraBusy) {
      _startWebPreview();
    } else {
      _stopWebPreview();
    }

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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isConnectingWebCamera)
                    const CircularProgressIndicator(color: Colors.white)
                  else
                    FilledButton.icon(
                      onPressed: () =>
                          _connectWebCamera(requestUsbPicker: true),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Hubungkan kamera Canon'),
                    ),
                  if (_isConnectingWebCamera) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Menyambungkan kamera...',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                  if (_webCameraError != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _webCameraError!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Future<void> _connectWebCamera({bool requestUsbPicker = false}) async {
    if (_isConnectingWebCamera) return;
    setState(() => _isConnectingWebCamera = true);
    try {
      const camera = WebGPhoto2Camera();
      final connected =
          await camera.connect(requestUsbPicker: requestUsbPicker);
      if (mounted && connected) {
        ref.read(webGPhoto2CameraConnectedProvider.notifier).state = true;
      }
    } catch (error, stackTrace) {
      debugPrint('[Canon EDSDK web] Connection failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        setState(() => _webCameraError = 'Gagal menyambungkan kamera: $error');
      }
    } finally {
      if (mounted) setState(() => _isConnectingWebCamera = false);
    }
  }

  void _startWebPreview() {
    if (_webPreviewIsRunning) return;
    _webPreviewIsRunning = true;
    final generation = ++_webPreviewGeneration;
    unawaited(_updateWebPreviewContinuously(generation));
  }

  void _stopWebPreview() {
    _webPreviewIsRunning = false;
    _webPreviewGeneration++;
  }

  void _startWindowsPreview() {
    if (_webPreviewIsRunning) return;
    _webPreviewIsRunning = true;
    final generation = ++_webPreviewGeneration;
    unawaited(_updateWindowsPreviewContinuously(generation));
  }

  Future<void> _updateWindowsPreviewContinuously(int generation) async {
    while (_webPreviewIsRunning &&
        generation == _webPreviewGeneration &&
        mounted) {
      final frameTimer = Stopwatch()..start();
      var failed = false;
      try {
        final bytes = await const WindowsEdsdkCamera().capturePreview();
        if (mounted &&
            _webPreviewIsRunning &&
            generation == _webPreviewGeneration &&
            ref.read(windowsEdsdkCameraConnectedProvider)) {
          setState(() => _webPreviewBytes = bytes);
        }
      } catch (error) {
        failed = true;
        debugPrint('[Canon EDSDK] Liveview frame failed: $error');
      }
      final frameDelay = failed
          ? const Duration(milliseconds: 500)
          : const Duration(milliseconds: 67) - frameTimer.elapsed;
      if (frameDelay > Duration.zero) {
        await Future<void>.delayed(frameDelay);
      }
    }
  }

  Future<void> _updateWebPreviewContinuously(int generation) async {
    while (_webPreviewIsRunning &&
        generation == _webPreviewGeneration &&
        mounted) {
      final frameTimer = Stopwatch()..start();
      var failed = false;
      try {
        final bytes = await const WebGPhoto2Camera().capturePreview();
        if (mounted &&
            _webPreviewIsRunning &&
            generation == _webPreviewGeneration &&
            ref.read(webGPhoto2CameraConnectedProvider)) {
          setState(() => _webPreviewBytes = bytes);
        }
      } catch (_) {
        // Back off after a camera failure to avoid repeated USB/CPU work.
        failed = true;
      }
      // Target 15 fps. Wait only for the remaining frame interval so a slow
      // camera operation does not add another fixed delay to every frame.
      final elapsed = frameTimer.elapsed;
      final frameDelay = failed
          ? const Duration(milliseconds: 500)
          : const Duration(milliseconds: 67) - elapsed;
      if (frameDelay > Duration.zero) {
        await Future<void>.delayed(frameDelay);
      }
    }
  }
}
