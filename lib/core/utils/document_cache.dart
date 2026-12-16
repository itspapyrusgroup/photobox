import 'dart:typed_data';

import 'document_cache_memory.dart'
    if (dart.library.io) 'document_cache_io.dart' as implementation;

Future<String> getCacheDirectoryPath() =>
    implementation.getCacheDirectoryPath();

Future<Uint8List?> getDocumentFromCache(String objectPath) =>
    implementation.getDocumentFromCache(objectPath);

Future<bool> hasDocumentInCache(String objectPath) =>
    implementation.hasDocumentInCache(objectPath);

Future<bool> saveDocumentToCache(String objectPath, Uint8List data) =>
    implementation.saveDocumentToCache(objectPath, data);

Future<void> removeDocumentFromCache(String objectPath) =>
    implementation.removeDocumentFromCache(objectPath);
