import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image/image.dart' as img;
import 'package:papyrusphotobox/core/network/app_http_client.dart';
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
    // Cukup cek tanda tangan format (cepat); decode penuh di isolate UI membuat daftar patah-patah.
    if (img.findDecoderForData(cached) != null) return cached;
    debugPrint('[doc] removing invalid cached thumbnail for $objectPath');
    await removeDocumentFromCache(cacheKey);
  }

  final branchId = ref.watch(branchNotifierProvider.select((v) => v?.branchId));
  if (branchId == null) return null;

  final env = ref.read(configurationsNotifierProvider).environment;
  final headers = await ref.read(requiredHttpHeadersProvider.future);

  final res = await appHttp.get(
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

  if (img.findDecoderForData(res.bodyBytes) == null) {
    throw StateError('Invalid image data returned for background thumbnail.');
  }
  await saveDocumentToCache(cacheKey, res.bodyBytes);
  return res.bodyBytes;
});
