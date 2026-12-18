import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:flutter/services.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_http_server.dart';

class LinuxGPhoto2Image {
  const LinuxGPhoto2Image({
    required this.bytes,
    required this.filename,
  });

  final Uint8List bytes;
  final String filename;
}

class LinuxGPhoto2CameraStatus {
  const LinuxGPhoto2CameraStatus({
    required this.connected,
    required this.model,
  });

  final bool connected;
  final String? model;
}

class LinuxGPhoto2CameraSetting {
  const LinuxGPhoto2CameraSetting({
    required this.name,
    required this.label,
    required this.value,
    required this.choices,
    required this.isRange,
    required this.rangeMin,
    required this.rangeMax,
    required this.rangeStep,
    required this.rangeValue,
  });

  final String name;
  final String label;
  final String value;
  final List<String> choices;
  final bool isRange;
  final double rangeMin;
  final double rangeMax;
  final double rangeStep;
  final double rangeValue;
}

class LinuxGPhoto2Camera {
  const LinuxGPhoto2Camera();

  static const _channel = MethodChannel(
    'papyrusphotobox/linux_gphoto2_camera',
  );

  static final _baseUri = Uri.parse(
    'http://127.0.0.1:${LinuxGPhoto2HttpServer.port}',
  );

  Future<bool> isAvailable() async {
    return (await status()).connected;
  }

  Future<LinuxGPhoto2CameraStatus> status() async {
    final response = await appHttp.get(_baseUri.resolve('/api/camera/status'));
    _ensureSuccessful(response);
    final body = jsonDecode(response.body);
    if (body is! Map<String, dynamic> ||
        body['data'] is! Map<String, dynamic>) {
      throw const FormatException('Invalid camera status response.');
    }
    final data = body['data'] as Map<String, dynamic>;
    final camera = data['camera'];
    if (data['connected'] is! bool ||
        camera is! Map<String, dynamic> ||
        camera['model'] is! String) {
      throw const FormatException('Invalid camera status response.');
    }
    final connected = data['connected'] as bool;
    final model = camera['model'] as String;
    if (connected && model.isEmpty) {
      throw const FormatException('Camera status did not include its model.');
    }
    return LinuxGPhoto2CameraStatus(
      connected: connected,
      model: connected ? model : null,
    );
  }

  Future<Uint8List> capturePreview() async {
    final response = await appHttp.get(_baseUri.resolve('/api/camera/preview'));
    _ensureSuccessful(response);
    if (response.bodyBytes.isEmpty) {
      throw StateError('libgphoto2 returned an empty camera preview.');
    }
    return response.bodyBytes;
  }

  Future<Uint8List> capturePreviewDirect() async {
    try {
      final bytes = await _channel.invokeMethod<Uint8List>('capturePreview');
      if (bytes == null || bytes.isEmpty) {
        throw StateError('libgphoto2 returned an empty camera preview.');
      }
      return bytes;
    } on PlatformException catch (error) {
      throw HttpException(error.message ?? error.code);
    }
  }

  Future<LinuxGPhoto2Image> capturePhoto() async {
    final response = await appHttp.post(_baseUri.resolve('/api/camera/capture'));
    _ensureSuccessful(response);
    final filename = response.headers['x-camera-filename'];
    if (response.bodyBytes.isEmpty || filename == null || filename.isEmpty) {
      throw const FormatException('Invalid camera capture response.');
    }
    return LinuxGPhoto2Image(
      bytes: response.bodyBytes,
      filename: filename,
    );
  }

  Future<String> capturePhotoToFile({
    required String directory,
    required String filename,
  }) async {
    try {
      final path = await _channel.invokeMethod<String>(
        'capturePhotoToFile',
        {'directory': directory, 'filename': filename},
      );
      if (path == null || path.isEmpty) {
        throw StateError('libgphoto2 did not return the captured photo path.');
      }
      return path;
    } on PlatformException catch (error) {
      throw HttpException(error.message ?? error.code);
    }
  }

  Future<List<LinuxGPhoto2CameraSetting>> getSettings() async {
    final result = await _channel.invokeListMethod<dynamic>('getCameraSettings');
    return (result ?? const [])
        .whereType<Map<dynamic, dynamic>>()
        .map((setting) => LinuxGPhoto2CameraSetting(
              name: setting['name'] as String,
              label: setting['label'] as String,
              value: setting['value'] as String,
              choices: (setting['choices'] as List<dynamic>).cast<String>(),
              isRange: setting['isRange'] as bool,
              rangeMin: (setting['rangeMin'] as num).toDouble(),
              rangeMax: (setting['rangeMax'] as num).toDouble(),
              rangeStep: (setting['rangeStep'] as num).toDouble(),
              rangeValue: (setting['rangeValue'] as num).toDouble(),
            ))
        .toList();
  }

  Future<void> setSetting({required String name, required String value}) async {
    await _channel.invokeMethod<void>(
      'setCameraSetting',
      {'name': name, 'value': value},
    );
  }

  Future<void> close() async {
    final response = await appHttp.post(_baseUri.resolve('/api/camera/close'));
    _ensureSuccessful(response);
  }

  static void _ensureSuccessful(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'Camera HTTP service returned ${response.statusCode}: ${response.body}',
        uri: response.request?.url,
      );
    }
  }
}
