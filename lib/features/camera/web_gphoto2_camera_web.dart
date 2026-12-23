import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import 'package:papyrusphotobox/core/network/app_http_client.dart';

@JS('webGPhoto2.choosePhotosDirectory')
external JSPromise<JSObject> _choosePhotosDirectory();

@JS('window.showDirectoryPicker')
external JSAny? get _showDirectoryPicker;

@JS('webGPhoto2.savePhotoLocally')
external JSPromise<JSAny?> _savePhotoLocally(
  JSString path,
  JSString filename,
  JSString encodedBytes,
);

class WebGPhoto2CameraSetting {
  const WebGPhoto2CameraSetting({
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

class WebGPhoto2Camera {
  const WebGPhoto2Camera();

  bool get supportsPhotosDirectoryPicker => _showDirectoryPicker != null;

  Uri _endpoint(String path) => Uri(
        scheme: Uri.base.scheme == 'https' ? 'https' : 'http',
        host: '127.0.0.1',
        port: 8083,
        path: path,
      );

  Future<bool> connect({bool requestUsbPicker = false}) async {
    final response = await appHttp.get(_endpoint('/api/camera/status'));
    if (response.statusCode != 200) {
      throw StateError('Camera service returned HTTP ${response.statusCode}.');
    }
    final status = jsonDecode(response.body) as Map<String, dynamic>;
    if (status['connected'] != true) {
      throw StateError(status['error'] as String? ?? 'Camera not found.');
    }
    return true;
  }

  Future<void> disconnect() async {
    // The local EDSDK service keeps the camera session open for the next page.
  }

  Future<({Uint8List bytes, String filename})> captureImage() async {
    final response = await appHttp.post(_endpoint('/api/camera/capture'));
    if (response.statusCode != 200) {
      throw StateError('Camera capture failed: ${response.body}');
    }
    return (
      bytes: response.bodyBytes,
      filename: response.headers['x-camera-filename'] ?? 'capture.jpg',
    );
  }

  Future<Uint8List> capturePreview() async {
    final response = await appHttp.get(_endpoint('/api/camera/preview'));
    if (response.statusCode != 200) {
      throw StateError('Camera preview failed: ${response.body}');
    }
    return response.bodyBytes;
  }

  Future<List<WebGPhoto2CameraSetting>> getSettings() async {
    final response = await appHttp.get(_endpoint('/api/camera/settings'));
    if (response.statusCode != 200) {
      throw StateError('Could not read camera settings: ${response.body}');
    }
    final values = jsonDecode(response.body) as List<dynamic>;
    return values.map((value) {
      final setting = value as Map<String, dynamic>;
      return WebGPhoto2CameraSetting(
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
      _endpoint('/api/camera/settings'),
      headers: const {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'value': value}),
    );
    if (response.statusCode != 200) {
      throw StateError('Could not update camera setting: ${response.body}');
    }
  }

  Future<String> choosePhotosDirectory() async {
    final result = await _choosePhotosDirectory().toDart;
    return (result['name'] as JSString).toDart;
  }

  Future<void> savePhotoLocally({
    required String path,
    required String filename,
    required Uint8List bytes,
  }) async {
    await _savePhotoLocally(
      path.toJS,
      filename.toJS,
      base64Encode(bytes).toJS,
    ).toDart;
  }
}
