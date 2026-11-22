import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

@JS('webGPhoto2.connect')
external JSPromise<JSAny?> _connectCamera();

@JS('webGPhoto2.captureImage')
external JSPromise<JSObject> _captureImage();

@JS('webGPhoto2.capturePreview')
external JSPromise<JSObject> _capturePreview();

class WebGPhoto2Camera {
  const WebGPhoto2Camera();

  Future<void> connect() async {
    await _connectCamera().toDart;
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
}
