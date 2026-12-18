import 'dart:typed_data';

final Map<String, Uint8List> _documents = {};

Future<String> getCacheDirectoryPath() async => 'memory://documents';

Future<Uint8List?> getDocumentFromCache(String objectPath) async =>
    _documents[objectPath];

Future<bool> hasDocumentInCache(String objectPath) async =>
    (_documents[objectPath]?.isNotEmpty) ?? false;

Future<bool> saveDocumentToCache(String objectPath, Uint8List data) async {
  _documents[objectPath] = data;
  return true;
}

Future<void> removeDocumentFromCache(String objectPath) async {
  _documents.remove(objectPath);
}
