import 'dart:typed_data';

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

  // The directory picker is only available in browsers that expose the API.
  bool get supportsPhotosDirectoryPicker => false;

  Future<bool> connect({bool requestUsbPicker = false}) async {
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

  Future<List<WebGPhoto2CameraSetting>> getSettings() async =>
      throw UnsupportedError(
          'Camera settings are only available in a browser.');

  Future<void> setSetting(
          {required String name, required String value}) async =>
      throw UnsupportedError(
          'Camera settings are only available in a browser.');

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
