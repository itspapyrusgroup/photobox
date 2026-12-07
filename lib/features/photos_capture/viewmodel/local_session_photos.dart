import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;

const _photoExtensions = {'.jpg', '.jpeg', '.png'};

/// Foto sesi yang tersimpan di folder disk transaksi (`<Photos Path>/<tanggal>/<kode>`), diurutkan menurut
/// nomor di akhir nama (`KODE_2` sebelum `KODE_10`). Hanya file yang berubah dalam [maxAge] terakhir yang diambil,
/// supaya sisa foto sesi lama dengan kode yang sama (ulang foto) tidak ikut terunggah.
///
/// Dipakai sebagai sumber kebenaran cadangan: kadang foto sudah tersimpan di disk tetapi tidak tercatat di state
/// aplikasi (mis. pendaftaran ke server kamera lokal gagal), sehingga daftar state kosong padahal fotonya ada.
Future<List<String>> listRecentLocalPhotos(
  String folderPath, {
  Duration maxAge = const Duration(minutes: 90),
  DateTime? now,
}) async {
  if (kIsWeb) return const [];
  final dir = Directory(folderPath);
  if (!await dir.exists()) return const [];
  final reference = now ?? DateTime.now();
  final found = <(String, int)>[];
  await for (final entity in dir.list(followLinks: false)) {
    if (entity is! File) continue;
    if (!_photoExtensions.contains(p.extension(entity.path).toLowerCase())) {
      continue;
    }
    final stat = await entity.stat();
    if (stat.size <= 0) continue;
    if (reference.difference(stat.modified) > maxAge) continue;
    found.add((entity.path, _trailingNumber(entity.path)));
  }
  found.sort((a, b) {
    final byNumber = a.$2.compareTo(b.$2);
    return byNumber != 0 ? byNumber : a.$1.compareTo(b.$1);
  });
  return found.map((e) => e.$1).toList();
}

int _trailingNumber(String path) {
  final match = RegExp(r'(\d+)$').firstMatch(p.basenameWithoutExtension(path));
  return match == null ? 1 << 30 : int.parse(match.group(1)!);
}

/// Daftar foto yang akan diunggah: dari state bila ada, kalau kosong dari folder disk.
Future<List<String>> resolveSessionPhotoPaths({
  required List<String> statePaths,
  required String Function() folderResolver,
  Duration maxAge = const Duration(minutes: 90),
}) async {
  final cleaned = statePaths.where((e) => e.trim().isNotEmpty).toList();
  if (cleaned.isNotEmpty) return cleaned;
  try {
    return await listRecentLocalPhotos(folderResolver(), maxAge: maxAge);
  } catch (_) {
    return const [];
  }
}

/// Membaca foto langsung dari disk. Null bila bukan file lokal yang bisa dibaca (mis. web, atau path milik
/// server kamera di mesin lain); pemanggil lalu memakai server kamera.
Future<Uint8List?> readLocalPhotoBytes(String path) async {
  if (kIsWeb) return null;
  try {
    final file = File(path);
    if (!await file.exists()) return null;
    final bytes = await file.readAsBytes();
    return bytes.isEmpty ? null : bytes;
  } catch (_) {
    return null;
  }
}
