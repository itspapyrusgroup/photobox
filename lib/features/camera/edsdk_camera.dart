import 'dart:convert';
import 'dart:typed_data';

import 'package:papyrusphotobox/core/network/app_http_client.dart';

class EdsdkCameraImage {
  const EdsdkCameraImage({
    required this.bytes,
    required this.filename,
  });

  final Uint8List bytes;
  final String filename;
}

class EdsdkCameraSetting {
  const EdsdkCameraSetting({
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

class EdsdkCamera {
  const EdsdkCamera();

  static final _baseUri = Uri.parse(
    'http://127.0.0.1:8083',
  );

  Future<String> connect() async {
    final response = await appHttp.get(_baseUri.resolve('/api/camera/status'));
    final body = _decodeResponse(response.body);
    if (response.statusCode != 200 || body['connected'] != true) {
      throw StateError(
        body['error'] as String? ??
            'Canon EDSDK service returned HTTP ${response.statusCode}.',
      );
    }
    return body['model'] as String? ?? 'Canon camera';
  }

  Future<Uint8List> capturePreview() async {
    final response = await appHttp.get(_baseUri.resolve('/api/camera/preview'));
    if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
      throw StateError('Canon EDSDK preview failed: ${response.body}');
    }
    return response.bodyBytes;
  }

  Future<EdsdkCameraImage> captureImage() async {
    final response = await appHttp.post(
      _baseUri.resolve('/api/camera/capture'),
    );
    if (response.statusCode != 200 || response.bodyBytes.isEmpty) {
      throw StateError('Canon EDSDK capture failed: ${response.body}');
    }
    return EdsdkCameraImage(
      bytes: response.bodyBytes,
      filename: response.headers['x-camera-filename'] ?? 'capture.jpg',
    );
  }

  Future<List<EdsdkCameraSetting>> getSettings() async {
    final response = await appHttp.get(_baseUri.resolve('/api/camera/settings'));
    if (response.statusCode != 200) {
      throw StateError('Could not read Canon camera settings: ${response.body}');
    }
    final values = jsonDecode(response.body) as List<dynamic>;
    return values.map((value) {
      final setting = value as Map<String, dynamic>;
      return EdsdkCameraSetting(
        name: setting['name'] as String,
        label: setting['label'] as String,
        value: setting['value'] as String,
        choices: (setting['choices'] as List<dynamic>).cast<String>(),
        isRange: setting['isRange'] as bool,
        rangeMin: (setting['rangeMin'] as num).toDouble(),
        rangeMax: (setting['rangeMax'] as num).toDouble(),
        rangeStep: (setting['rangeStep'] as num).toDouble(),
        rangeValue: (setting['rangeValue'] as num).toDouble(),
      );
    }).toList();
  }

  Future<void> setSetting({required String name, required String value}) async {
    final response = await appHttp.post(
      _baseUri.resolve('/api/camera/settings'),
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'value': value}),
    );
    if (response.statusCode != 200) {
      throw StateError('Could not update Canon camera setting: ${response.body}');
    }
  }

  Future<void> disconnect() => Future.value();

  Map<String, dynamic> _decodeResponse(String body) {
    try {
      return jsonDecode(body) as Map<String, dynamic>;
    } on FormatException {
      throw FormatException('Invalid Canon EDSDK service response: $body');
    } on TypeError {
      throw FormatException('Invalid Canon EDSDK service response: $body');
    }
  }
}
