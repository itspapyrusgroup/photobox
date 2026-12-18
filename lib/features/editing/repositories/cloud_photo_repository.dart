import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/document_cache.dart';
import 'package:papyrusphotobox/core/utils/image.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';

/// Penyimpanan foto di cloud lewat BFF (mode "Simpan foto di cloud").
/// Dibuat tanpa code generation: provider ditulis manual.
final cloudPhotoRepositoryProvider =
    Provider<CloudPhotoRepository>((ref) => CloudPhotoRepository(ref));

/// Peta path foto lokal (server kamera) -> path cloud (`photobox/<kode>/<uuid>`) untuk sesi ini,
/// agar foto yang sudah diunggah saat sesi pengambilan tidak diunggah ulang di tahap edit.
final cloudPhotoPathsProvider =
    StateProvider<Map<String, String>>((ref) => const {});

class CloudPhotoRepository {
  const CloudPhotoRepository(this._ref);

  final Ref _ref;

  String _errorMessage(http.Response res) {
    // 413 dijawab nginx dengan HTML, bukan JSON.
    if (res.statusCode == 413) return 'Photo is too large for the server (HTTP 413)';
    try {
      final body = jsonDecode(res.body);
      if (body is Map<String, dynamic> && body['message'] is String) {
        return body['message'] as String;
      }
    } catch (_) {}
    return 'HTTP ${res.statusCode}';
  }

  /// Mengunggah byte gambar (JPEG/PNG) ke BFF. Mengembalikan path S3
  /// `photobox/<kode transaksi>/<uuid>` yang dibentuk server.
  // Batasi unggahan paralel: puluhan unggahan serentak pernah membuat API internal kehabisan memori
  // (502). Dart satu isolate, jadi antrean sederhana ini aman tanpa kunci.
  static const _maxConcurrentUploads = 4;
  static const _uploadRetries = 2;
  static int _activeUploads = 0;
  static final _uploadQueue = <Completer<void>>[];

  static Future<void> _acquireUploadSlot() async {
    if (_activeUploads < _maxConcurrentUploads) {
      _activeUploads++;
      return;
    }
    final c = Completer<void>();
    _uploadQueue.add(c);
    await c.future; // slot dialihkan langsung dari _releaseUploadSlot
  }

  static void _releaseUploadSlot() {
    if (_uploadQueue.isNotEmpty) {
      _uploadQueue.removeAt(0).complete();
    } else {
      _activeUploads--;
    }
  }

  /// Mengunggah foto ke BFF: maksimal 4 unggahan berjalan bersamaan, dan diulang
  /// (jeda 1 dtk, 2 dtk) bila gagal sementara, mis. 502 saat server memulai ulang.
  Future<Either<Failure, PhotoPathModel>> upload({
    required String transactionId,
    required Uint8List bytes,
    bool isLocked = false,
  }) async {
    // Foto besar (mis. PNG hasil rotasi puluhan MB) diperkecil dulu agar tidak ditolak server (413).
    bytes = await shrinkImageForUpload(bytes);
    await _acquireUploadSlot();
    try {
      var result = await _uploadOnce(
          transactionId: transactionId, bytes: bytes, isLocked: isLocked);
      for (var i = 1;
          i <= _uploadRetries &&
              result.isLeft() &&
              !result.fold((l) => l.message.contains('413'), (_) => false);
          i++) {
        await Future.delayed(Duration(seconds: i));
        result = await _uploadOnce(
            transactionId: transactionId, bytes: bytes, isLocked: isLocked);
      }
      return result;
    } finally {
      _releaseUploadSlot();
    }
  }

  Future<Either<Failure, PhotoPathModel>> _uploadOnce({
    required String transactionId,
    required Uint8List bytes,
    bool isLocked = false,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);
    final uri = Uri.parse('${env.bffApiUrl}/transaction/photos/upload').replace(
      queryParameters: {
        'transaction_id': transactionId,
        if (isLocked) 'is_locked': 'true',
      },
    );

    return handleHttp(
      request: () => appHttp.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/octet-stream',
          ...headers,
        },
        body: bytes,
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          return Left(ServerFailure(_errorMessage(res)));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = resBodyMap['data'] as Map<String, dynamic>;
        return PhotoPathModel(filePath: data['photo_url'] as String);
      },
    );
  }

  /// Membaca foto dari cloud lewat BFF (hanya path milik transaksi itu).
  ///
  /// Dengan [resizeTo], BFF mengirim thumbnail (`?w=`) sehingga yang diunduh puluhan KB, bukan berkas asli
  /// ±8 MB. Hasilnya disimpan di cache perangkat (path berisi uuid, isinya tidak berubah).
  Future<Either<Failure, PhotoFileModel>> fetch({
    required String transactionId,
    required String photoUrl,
    int? resizeTo,
  }) async {
    // Akhiran ".w480" (bukan "?w=480"): "?" tidak valid di nama berkas Windows.
    final cacheKey = resizeTo != null ? '$photoUrl.w$resizeTo' : photoUrl;
    final cached = await getDocumentFromCache(cacheKey);
    if (cached != null) {
      return Right(PhotoFileModel(filePath: photoUrl, fileBytes: cached));
    }

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);
    final uri = Uri.parse('${env.bffApiUrl}/transaction/photos/file').replace(
      queryParameters: {
        'transaction_id': transactionId,
        'photo_url': photoUrl,
        if (resizeTo != null) 'w': '$resizeTo',
      },
    );

    return handleHttp(
      request: () => appHttp.get(uri, headers: {'Accept': '*/*', ...headers}),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          return Left(ServerFailure(_errorMessage(res)));
        }
        return null;
      },
      parse: (res) async {
        var bytes = res.bodyBytes;
        // BFF yang mengenal `w` sudah mengecilkan gambar (puluhan KB). Bila yang datang masih besar
        // (BFF lama), susutkan di perangkat seperti sebelumnya.
        if (resizeTo != null && bytes.length > 300 * 1024) {
          bytes = await scaleDownImage(bytes, resizeTo);
        }
        await saveDocumentToCache(cacheKey, bytes);
        return PhotoFileModel(filePath: photoUrl, fileBytes: bytes);
      },
    );
  }
}
