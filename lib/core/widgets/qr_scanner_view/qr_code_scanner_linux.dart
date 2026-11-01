import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/qr_scanner_view/camera.dart';
import 'package:papyrusphotobox/core/widgets/qr_scanner_view/qr_scan_frame.dart';
import 'package:qr_code_vision/qr_code_vision.dart';

class QrCodeScannerLinux extends StatefulWidget {
  const QrCodeScannerLinux({
    super.key,
    this.width,
    this.height,
    this.onQrCodeFound,
  });

  final double? width;
  final double? height;
  final void Function(String value)? onQrCodeFound;

  @override
  State<QrCodeScannerLinux> createState() => _QrCodeScannerLinuxState();
}

class _QrCodeScannerLinuxState extends State<QrCodeScannerLinux> {
  final _camera = Camera();
  final _qrCode = QrCode();


  final int _scannerFps = 5;

  bool _isCameraInitialized = false;
  bool _isCapturing = false;

  Stream<Uint8List>? _frameStream;
  Uint8List? _latestFrameBytes;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _initializeCamera());
  }

  @override
  void dispose() {
    _isCameraInitialized = false;
    _camera.disposeCamera();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    await _camera.initCamera();

    try {
      _frameStream = _camera.streamFrames();
    } catch (e) {
      print('[CameraException]: $e');
    }

    setState(() {
      _isCameraInitialized = true;
    });

    // Start capturing
    _captureFrame();
  }

  void _captureFrame() async {
    if (!_isCameraInitialized || _isCapturing) return;

    _isCapturing = true;

    try {
      final image = await _camera.capture();
      final imageBytes = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (!context.mounted) return;

      setState(() => _latestFrameBytes = imageBytes?.buffer.asUint8List());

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
        widget.onQrCodeFound?.call(_qrCode.content!.text);
      }
    } on CameraException catch (e) {
      print('[CameraException]: ${e.description ?? e.code}');
    } catch (e) {
      print('Error scanning QR code: $e');
    }

    _isCapturing = false;

    // Schedule the next frame
    final captureNextFrame = !_isCapturing && _qrCode.content == null;
    if (captureNextFrame) {
      Future.delayed(
        Duration(milliseconds: 1000 ~/ _scannerFps),
        _captureFrame,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isReady = _isCameraInitialized &&
        _camera.isInitialized &&
        _latestFrameBytes != null;

    if (!isReady) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: const FullscreenProgressIndicator(text: 'Preparing Camera...'),
      );
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ClipRRect(
        borderRadius: radiiBig,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()..scale(-1.0, 1.0, 1.0), // efek mirror
                child: Image.memory(
                  _latestFrameBytes!,
                  width: widget.width,
                  height: widget.height,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                ),
              ),
            ),
            // When stream is used, the app crashed when QR is detected.
            // Probably the error is from scanning the frame.
            // StreamBuilder<Uint8List>(
            //   stream: _frameStream,
            //   builder: (context, snap) {
            //     if (snap.connectionState == ConnectionState.waiting) {
            //       return const CircularProgressIndicator();
            //     }
            //     if (snap.hasData) {
            //       return Image.memory(
            //         snap.data!,
            //         width: widget.width,
            //         height: widget.height,
            //         fit: BoxFit.cover,
            //         gaplessPlayback: true,
            //       );
            //     }
            //     return const Text("Menunggu stream...");
            //   },
            // ),
            const Positioned.fill(child: Center(child: QrCodeFrame())),
          ],
        ),
      ),
    );
  }
}
