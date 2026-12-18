import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/document_cache.dart';

/// Lebar thumbnail aset di daftar (px). BackgroundCard menampilkan ±220 logical px.
const documentThumbnailWidth = 440;

/// Thumbnail aset (mis. background) dari BFF lewat `/document?...&w=440`, dengan cache di perangkat.
/// Berkas asli bisa ±8 MB, padahal daftar hanya butuh ratusan KB. Hanya untuk TAMPILAN: pemakaian
/// aset di kanvas tetap memakai [getDocumentProvider] (berkas penuh). Provider manual (tanpa codegen).
///
/// BFF lama yang belum mengenal `w` mengirim berkas penuh; hasilnya tetap benar, hanya tidak lebih kecil.
final getDocumentThumbnailProvider =
    FutureProvider.family<Uint8List?, String?>((ref, objectPath) async {
  if (objectPath == null) return null;

  // Akhiran ".w440" (bukan "?w=440"): "?" tidak valid di nama berkas Windows.
  final cacheKey = '$objectPath.w$documentThumbnailWidth';
  final cached = await getDocumentFromCache(cacheKey);
  if (cached != null) {
    if (img.decodeImage(cached) != null) return cached;
    debugPrint('[doc] removing invalid cached thumbnail for $objectPath');
    await removeDocumentFromCache(cacheKey);
  }

  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  if (branchId == null) return null;

  final env = ref.read(configurationsNotifierProvider).environment;
  final headers = await ref.read(requiredHttpHeadersProvider.future);

  final res = await http.get(
    Uri.parse('${env.bffApiUrl}/document').replace(
      queryParameters: {
        'branch_id': '$branchId',
        'objectPath': objectPath,
        'w': '$documentThumbnailWidth',
      },
    ),
    headers: {'accept': '*/*', ...headers},
  );
  debugPrint(
      '[doc] thumbnail HTTP ${res.statusCode} ${res.bodyBytes.length} byte untuk $objectPath');

  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw StateError(
      'Failed to load thumbnail (HTTP ${res.statusCode}): ${res.body}',
    );
  }

  if (img.decodeImage(res.bodyBytes) == null) {
    throw StateError('Invalid image data returned for background thumbnail.');
  }
  await saveDocumentToCache(cacheKey, res.bodyBytes);
  return res.bodyBytes;
});

const _backgroundImagePathManifest =
    'editing/catalog/background-image-paths.json';
Future<void> _backgroundImageManifestQueue = Future<void>.value();

/// Tracks the current image URL for a background. When the URL changes, remove
/// the old full-size image and thumbnail from disk so renamed theme assets do
/// not accumulate in the document cache.
Future<void> updateCachedBackgroundImagePath({
  required String backgroundId,
  required String imagePath,
}) {
  final update = _backgroundImageManifestQueue.then((_) async {
    Map<String, dynamic> paths = {};
    try {
      final bytes = await getDocumentFromCache(_backgroundImagePathManifest);
      if (bytes != null) {
        paths = Map<String, dynamic>.from(
          jsonDecode(utf8.decode(bytes)) as Map,
        );
      }
    } catch (_) {
      paths = {};
    }

    final previousPath = paths[backgroundId] as String?;
    paths[backgroundId] = imagePath;

    if (previousPath != null &&
        previousPath.isNotEmpty &&
        previousPath != imagePath &&
        !paths.entries.any(
          (entry) => entry.key != backgroundId && entry.value == previousPath,
        )) {
      await removeDocumentFromCache(previousPath);
      await removeDocumentFromCache(
        '$previousPath.w$documentThumbnailWidth',
      );
    }

    await saveDocumentToCache(
      _backgroundImagePathManifest,
      Uint8List.fromList(utf8.encode(jsonEncode(paths))),
    );
  });
  _backgroundImageManifestQueue = update.catchError((Object _) {});
  return update;
}
