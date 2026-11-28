import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/qr_scanner_view/qr_scan_frame.dart';
import 'package:papyrusphotobox/features/camera/linux_webcam_camera.dart';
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
  final _camera = const LinuxWebcamCamera();
  final _qrCode = QrCode();
  Timer? _retryTimer;
  ui.Image? _latestFrame;
  String? _cameraError;
  bool _isCapturing = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _captureFrame());
  }

  @override
  void dispose() {
    _retryTimer?.cancel();
    _latestFrame?.dispose();
    unawaited(_camera.close());
    super.dispose();
  }

  Future<void> _captureFrame() async {
    if (!mounted || _isCapturing || _qrCode.content != null) return;
    _isCapturing = true;

    try {
      final pixels = await _camera.captureQrFrame();
      _qrCode.scanRgbaBytes(
        pixels,
        LinuxWebcamCamera.qrFrameWidth,
        LinuxWebcamCamera.qrFrameHeight,
        ignoreIfUnreadable: true,
      );
      final frame = await _camera.decodeFrame(
        pixels,
        width: LinuxWebcamCamera.qrFrameWidth,
        height: LinuxWebcamCamera.qrFrameHeight,
      );

      final detectedCode = _qrCode.content?.text;
      if (!mounted) {
        frame.dispose();
        return;
      }
      final previousFrame = _latestFrame;
      setState(() {
        _isLoading = false;
        _cameraError = null;
        _latestFrame = frame;
      });
      previousFrame?.dispose();
      if (detectedCode != null) widget.onQrCodeFound?.call(detectedCode);
    } catch (error) {
      if (mounted) {
        final message = error is StateError
            ? error.message.toString()
            : 'Could not read a preview from the Linux camera.';
        if (_cameraError != message) {
          debugPrint('[Linux QR scanner] $error');
        }
        setState(() {
          _isLoading = false;
          _cameraError = message;
        });
      }
    } finally {
      _isCapturing = false;
      if (mounted && _qrCode.content == null) {
        _retryTimer = Timer(
          _cameraError == null
              ? const Duration(milliseconds: 100)
              : const Duration(seconds: 2),
          () => unawaited(_captureFrame()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final latestFrame = _latestFrame;
    if (latestFrame == null) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: _isLoading
            ? const FullscreenProgressIndicator(text: 'Preparing Camera...')
            : Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _cameraError ?? 'Linux camera preview is unavailable.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        _retryTimer?.cancel();
                        setState(() {
                          _isLoading = true;
                          _cameraError = null;
                        });
                        unawaited(_captureFrame());
                      },
                      child: const Text('RETRY'),
                    ),
                  ],
                ),
              ),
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
              child: Transform.flip(
                flipX: true,
                child: RawImage(image: latestFrame, fit: BoxFit.cover),
              ),
            ),
            const Positioned.fill(child: Center(child: QrCodeFrame())),
          ],
        ),
      ),
    );
  }
}
