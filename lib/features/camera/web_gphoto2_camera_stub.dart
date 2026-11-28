import 'dart:typed_data';

class WebGPhoto2Camera {
  const WebGPhoto2Camera();

  Future<void> connect() async {
    throw UnsupportedError('Web-gPhoto2 is only available in a browser.');
  }

  Future<void> disconnect() async {
    throw UnsupportedError('Web-gPhoto2 is only available in a browser.');
  }

  Future<({Uint8List bytes, String filename})> captureImage() async {
    throw UnsupportedError('Web-gPhoto2 is only available in a browser.');
  }

  Future<Uint8List> capturePreview() async {
    throw UnsupportedError('Web-gPhoto2 is only available in a browser.');
  }

  Future<String> choosePhotosDirectory() async {
    throw UnsupportedError(
        'Local folder selection is only available in a browser.');
  }

  Future<void> savePhotoLocally({
    required String path,
    required String filename,
    required Uint8List bytes,
  }) async {
    throw UnsupportedError(
        'Local photo saving is only available in a browser.');
  }
}
