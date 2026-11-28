import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';

class LinuxWebcamCamera {
  static const _channel = MethodChannel('papyrusphotobox/linux_webcam');
  static const qrFrameWidth = 320;
  static const qrFrameHeight = 240;

  const LinuxWebcamCamera();

  Future<ui.Image> decodeFrame(
    Uint8List pixels, {
    int width = qrFrameWidth,
    int height = qrFrameHeight,
  }) {
    if (pixels.lengthInBytes != width * height * 4) {
      throw StateError('The Linux webcam returned an invalid RGBA frame.');
    }
    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      pixels,
      width,
      height,
      ui.PixelFormat.rgba8888,
      completer.complete,
    );
    return completer.future;
  }

  Future<Uint8List> captureQrFrame() async {
    try {
      final bytes = await _channel.invokeMethod<Uint8List>(
        'captureWebcamQrFrame',
      );
      if (bytes == null || bytes.isEmpty) {
        throw StateError('The Linux webcam returned an empty frame.');
      }
      return bytes;
    } on PlatformException catch (error) {
      throw StateError(error.message ?? error.code);
    }
  }

  Future<void> close() async {
    try {
      await _channel.invokeMethod<void>('closeWebcam');
    } on PlatformException {
      // The webcam may already be closed when the scanner route is disposed.
    }
  }
}
