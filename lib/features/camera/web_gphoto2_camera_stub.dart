import 'dart:typed_data';

class WebGPhoto2Camera {
  const WebGPhoto2Camera();

  Future<void> connect() async {
    throw UnsupportedError('Web-gPhoto2 is only available in a browser.');
  }

  Future<({Uint8List bytes, String filename})> captureImage() async {
    throw UnsupportedError('Web-gPhoto2 is only available in a browser.');
  }

  Future<Uint8List> capturePreview() async {
    throw UnsupportedError('Web-gPhoto2 is only available in a browser.');
  }
}
