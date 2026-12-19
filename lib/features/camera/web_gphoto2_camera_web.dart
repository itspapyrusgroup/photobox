import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

@JS('webGPhoto2.connect')
external JSPromise<JSObject> _connectCamera();

@JS('webGPhoto2.connectWithPicker')
external JSPromise<JSObject> _connectCameraWithPicker();

@JS('webGPhoto2.disconnect')
external JSPromise<JSAny?> _disconnectCamera();

@JS('webGPhoto2.captureImage')
external JSPromise<JSObject> _captureImage();

@JS('webGPhoto2.capturePreview')
external JSPromise<JSUint8Array> _capturePreview();

@JS('webGPhoto2.choosePhotosDirectory')
external JSPromise<JSObject> _choosePhotosDirectory();

@JS('webGPhoto2.savePhotoLocally')
external JSPromise<JSAny?> _savePhotoLocally(
  JSString path,
  JSString filename,
  JSString encodedBytes,
);

@JS('webGPhoto2.getCameraSettings')
external JSPromise<JSString> _getCameraSettings();

@JS('webGPhoto2.setCameraSetting')
external JSPromise<JSAny?> _setCameraSetting(JSString name, JSString value);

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

  Future<bool> connect({bool requestUsbPicker = false}) async {
    final result =
        await (requestUsbPicker ? _connectCameraWithPicker() : _connectCamera())
            .toDart;
    return (result['mode'] as JSString).toDart != 'needs-picker';
  }

  Future<void> disconnect() async {
    await _disconnectCamera().toDart;
  }

  Future<({Uint8List bytes, String filename})> captureImage() async {
    final result = await _captureImage().toDart;
    final encoded = result['base64'] as JSString;
    final filename = result['filename'] as JSString;
    return (
      bytes: base64Decode(encoded.toDart),
      filename: filename.toDart,
    );
  }

  Future<Uint8List> capturePreview() async {
    return (await _capturePreview().toDart).toDart;
  }

  Future<List<WebGPhoto2CameraSetting>> getSettings() async {
    final json = (await _getCameraSettings().toDart).toDart;
    final values = jsonDecode(json) as List<dynamic>;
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
    await _setCameraSetting(name.toJS, value.toJS).toDart;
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
