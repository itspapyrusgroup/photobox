import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

@JS('webGPhoto2.connect')
external JSPromise<JSAny?> _connectCamera();

@JS('webGPhoto2.disconnect')
external JSPromise<JSAny?> _disconnectCamera();

@JS('webGPhoto2.captureImage')
external JSPromise<JSObject> _captureImage();

@JS('webGPhoto2.capturePreview')
external JSPromise<JSObject> _capturePreview();

@JS('webGPhoto2.choosePhotosDirectory')
external JSPromise<JSObject> _choosePhotosDirectory();

@JS('webGPhoto2.savePhotoLocally')
external JSPromise<JSAny?> _savePhotoLocally(
  JSString path,
  JSString filename,
  JSString encodedBytes,
);

class WebGPhoto2Camera {
  const WebGPhoto2Camera();

  Future<void> connect() async {
    await _connectCamera().toDart;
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
    final result = await _capturePreview().toDart;
    final encoded = result['base64'] as JSString;
    return base64Decode(encoded.toDart);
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
