import 'dart:typed_data';

import 'package:flutter/services.dart';

class WindowsEdsdkCameraImage {
  const WindowsEdsdkCameraImage({
    required this.bytes,
    required this.filename,
  });

  final Uint8List bytes;
  final String filename;
}

class WindowsEdsdkCamera {
  const WindowsEdsdkCamera();

  static const _channel = MethodChannel(
    'papyrusphotobox/windows_edsdk_camera',
  );

  Future<String> connect() async {
    final status = await _channel.invokeMapMethod<String, dynamic>('connect');
    if (status?['connected'] != true) {
      throw StateError('Canon EDSDK did not connect to a camera.');
    }
    return status?['model'] as String? ?? 'Canon camera';
  }

  Future<Uint8List> capturePreview() async {
    final bytes = await _channel.invokeMethod<Uint8List>('capturePreview');
    if (bytes == null || bytes.isEmpty) {
      throw StateError('Canon EDSDK returned an empty liveview frame.');
    }
    return bytes;
  }

  Future<WindowsEdsdkCameraImage> captureImage() async {
    final result = await _channel.invokeMapMethod<String, dynamic>(
      'captureImage',
    );
    final bytes = result?['bytes'];
    final filename = result?['filename'];
    if (bytes is! Uint8List || bytes.isEmpty || filename is! String) {
      throw const FormatException('Canon EDSDK returned an invalid capture.');
    }
    return WindowsEdsdkCameraImage(bytes: bytes, filename: filename);
  }

  Future<void> disconnect() async {
    await _channel.invokeMethod<void>('disconnect');
  }
}
