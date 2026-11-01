import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:camera/camera.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/utils/temp_file.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/qr_scanner_view/qr_scan_frame.dart';
import 'package:qr_code_vision/qr_code_vision.dart';

class QrCodeScannerUniversal extends StatefulWidget {
  const QrCodeScannerUniversal({
    super.key,
    this.width,
    this.height,
    this.onQrCodeFound,
  });

  final double? width;
  final double? height;
  final void Function(String value)? onQrCodeFound;

  @override
  State<QrCodeScannerUniversal> createState() => _QrCodeScannerUniversalState();
}

class _QrCodeScannerUniversalState extends State<QrCodeScannerUniversal> {
  late CameraController _cameraController;
  final _qrCode = QrCode();

  final int _scannerFps = 5;

  bool _isCameraInitialized = false;
  bool _isCapturing = false;
  bool _hasInitializedCameraController = false;

  ui.Image? _latestFrame;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initializeCamera());
  }

  @override
  void dispose() {
    _isCameraInitialized = false;
    _latestFrame?.dispose();
    if (_hasInitializedCameraController) {
      _cameraController.dispose();
    }
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final frontCamera = cameras.firstWhereOrNull(
      (c) => c.lensDirection == CameraLensDirection.front,
    );

    _cameraController = CameraController(
      frontCamera ?? cameras[0],
      ResolutionPreset.medium,
    );
    await _cameraController.initialize();

    if (!mounted) {
      await _cameraController.dispose();
      return;
    }

    _hasInitializedCameraController = true;
    setState(() => _isCameraInitialized = true);

    // Start capturing
    _captureFrame();
  }

  void _captureFrame() async {
    if (!_isCameraInitialized || _isCapturing) return;

    _isCapturing = true;
    String? framePath;
    ui.Image? image;

    try {
      final xFile = await _cameraController.takePicture();
      framePath = xFile.path;

      image = await convertXFileToUiImage(xFile);

      final byteData =
          (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!
              .buffer
              .asUint8List();

      _qrCode.scanRgbaBytes(
        byteData,
        image.width,
        image.height,
        ignoreIfUnreadable: true,
      );

      if (_qrCode.content?.text != null) {
        if (mounted) {
          setState(() => _latestFrame = image);
          image = null; // Keep the matched frame for the frozen preview.
          widget.onQrCodeFound?.call(_qrCode.content!.text);
        }
      }
    } on CameraException catch (e) {
      print('[CameraException]: ${e.description ?? e.code}');
    } catch (e) {
      print('Error scanning QR code: $e');
    } finally {
      image?.dispose();
      try {
        // Delete the temporary photo after its pixels have been decoded.
        if (framePath != null) await deleteTemporaryFile(framePath!);
      } catch (_) {}
    }

    _isCapturing = false;

    // Schedule the next frame
    final captureNextFrame = mounted && _qrCode.content == null;
    if (captureNextFrame) {
      Future.delayed(
        Duration(milliseconds: 1000 ~/ _scannerFps),
        _captureFrame,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isReady =
        _isCameraInitialized && _cameraController.value.previewSize != null;

    if (!isReady) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: const FullscreenProgressIndicator(text: 'Preparing Camera...'),
      );
    }

    final sensorOrientation = _cameraController.description.sensorOrientation;
    final isPortraitOrientation = [90, 270].contains(sensorOrientation);

    final previewSize = _cameraController.value.previewSize!;
    final aspectRatio = math.max(previewSize.height / previewSize.width,
        previewSize.width / previewSize.height);

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: FittedBox(
        fit: BoxFit.fitHeight,
        child: SizedBox(
          height: widget.height,
          child: AspectRatio(
            aspectRatio: aspectRatio,
            child: ClipRRect(
              borderRadius: radiiBig,
              child: _qrCode.content?.text == null
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        if (isAndroidPlatform)
                          Transform.flip(
                            flipX: isPortraitOrientation,
                            child: RotatedBox(
                              quarterTurns: 1,
                              child: CameraPreview(_cameraController),
                            ),
                          )
                        else
                          CameraPreview(_cameraController),
                        const QrCodeFrame(),
                      ],
                    )
                  : FutureBuilder<ByteData?>(
                      future: _latestFrame!.toByteData(
                        format: ui.ImageByteFormat.png,
                      ),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const InlineProgressIndicator();
                        }
                        return Image.memory(
                          snapshot.data!.buffer.asUint8List(),
                          width: widget.width,
                          height: widget.height,
                          fit: BoxFit.cover,
                        );
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
