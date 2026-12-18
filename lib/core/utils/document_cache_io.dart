import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

Future<String> getCacheDirectoryPath() async {
  final directory = await getApplicationDocumentsDirectory();
  return '${directory.path}/Papyrus Photobox/cache/document';
}

Future<Uint8List?> getDocumentFromCache(String objectPath) async {
  try {
    final file = File('${await getCacheDirectoryPath()}/$objectPath');
    if (await file.exists()) return await file.readAsBytes();
  } catch (_) {}
  return null;
}

/// Cek keberadaan berkas tanpa membaca isinya (sync mengecek ratusan aset; membaca semuanya boros memori).
Future<bool> hasDocumentInCache(String objectPath) async {
  try {
    final file = File('${await getCacheDirectoryPath()}/$objectPath');
    return await file.exists() && await file.length() > 0;
  } catch (_) {
    return false;
  }
}

Future<bool> saveDocumentToCache(String objectPath, Uint8List data) async {
  try {
    final file = File('${await getCacheDirectoryPath()}/$objectPath');
    await file.create(recursive: true);
    await file.writeAsBytes(data);
    return true;
  } catch (_) {
    return false;
  }
}

Future<void> removeDocumentFromCache(String objectPath) async {
  try {
    final file = File('${await getCacheDirectoryPath()}/$objectPath');
    if (await file.exists()) await file.delete();
  } catch (_) {}
}
