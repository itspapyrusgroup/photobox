import 'dart:io';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:collection/collection.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_notifier.dart';
import 'package:papyrusphotobox/core/providers/photos_folder.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/repositories/photobooth_workflow_repository.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/features/camera/repositories/dedicated_camera_repository.dart';
import 'package:papyrusphotobox/features/editing/model/photos_submit_request_model.dart';
import 'package:papyrusphotobox/features/editing/repositories/cloud_photo_repository.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:papyrusphotobox/features/transaction_scan/repositories/transaction_scan_repository.dart';
import 'package:path/path.dart' as p;
import 'package:papyrusphotobox/features/photos_capture/viewmodel/local_session_photos.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

/// Mode cloud: unggah semua foto hasil pengambilan ke BFF (S3) lalu daftarkan ke server
/// (`photos/submit`, is_uploaded=true) supaya tab pengedit bisa memuatnya lewat kode transaksi.
/// Dipanggil di PC pengambil foto sebelum status transaksi menjadi EDIT_PHOTO.
/// Mengembalikan jumlah foto terunggah (0 bila mode cloud mati atau tidak ada foto).
///
/// [transactionId] dan [localPaths] adalah salinan data sesi yang diambil saat unggahan dimulai. Percobaan ulang
/// WAJIB memakainya: layar terima kasih mereset state pengambilan foto setelah 30 dtk, sehingga membaca ulang
/// state itu menghasilkan daftar kosong (dulu dianggap "sukses" lalu status maju ke EDIT_PHOTO tanpa foto).
Future<Either<Failure, int>> uploadCapturedPhotosToCloud(
  ProviderContainer ref, {
  String? transactionId,
  List<String>? localPaths,
}) async {
  final env = ref.read(configurationsNotifierProvider).environment;
  debugPrint(
      '[cloud] akhir sesi foto: cloudPhotos=${env.cloudPhotos} bffApiUrl=${env.bffApiUrl}');
  if (!env.cloudPhotos) return const Right(0);

  final capture = ref.read(photosCaptureViewmodelProvider);
  final txId = transactionId ?? capture.transaction.transactionId;
  final paths =
      (localPaths ?? capture.capturedPhotoPaths.map((p) => p.filePath).toList())
          .where((p) => p.trim().isNotEmpty)
          .toList();
  debugPrint('[cloud] foto sesi tidak-kosong=${paths.length}');
  // Mode cloud tanpa foto = ada yang salah. Jangan dianggap sukses: status tidak boleh maju ke EDIT_PHOTO tanpa foto.
  if (paths.isEmpty) return Left(AppFailure('No captured photos to upload'));

  final camera = ref.read(dedicatedCameraRepositoryProvider);
  final cloud = ref.read(cloudPhotoRepositoryProvider);
  final known = ref.read(cloudPhotoPathsProvider);

  final uploads = await Future.wait(paths.map((local) async {
    // Foto yang sudah pernah diunggah (mis. percobaan sebelumnya) tidak diunggah ulang.
    final existing = known[local];
    if (existing != null) {
      return Right<Failure, MapEntry<String, String>>(
          MapEntry(local, existing));
    }
    // Utamakan file di disk: unggahan tidak boleh bergantung pada server kamera lokal (port 8080) yang bisa
    // sedang bermasalah. Server kamera hanya cadangan (mis. path bukan milik mesin ini).
    final direct = await readLocalPhotoBytes(local);
    if (direct != null) {
      final uploaded = await cloud.upload(transactionId: txId, bytes: direct);
      return uploaded.map((u) => MapEntry(local, u.filePath));
    }
    final original = await camera.preview(pathImage: local);
    return await original.fold(
      (l) async => Left<Failure, MapEntry<String, String>>(l),
      (r) async {
        final uploaded =
            await cloud.upload(transactionId: txId, bytes: r.fileBytes);
        return uploaded.map((u) => MapEntry(local, u.filePath));
      },
    );
  }));

  // Simpan yang berhasil agar percobaan ulang hanya mengunggah sisanya.
  final succeeded = uploads
      .map((e) => e.fold((_) => null, (entry) => entry))
      .whereType<MapEntry<String, String>>();
  if (succeeded.isNotEmpty) {
    ref.read(cloudPhotoPathsProvider.notifier).update(
          (m) => {...m, for (final e in succeeded) e.key: e.value},
        );
  }

  debugPrint(
      '[cloud] unggah selesai: ${uploads.where((e) => e.isRight()).length}/${uploads.length} berhasil');
  final failed = uploads.firstWhereOrNull((e) => e.isLeft());
  if (failed != null) {
    debugPrint('[cloud] gagal: ${failed.fold((l) => l.message, (_) => '')}');
    final Failure failure =
        failed.fold((l) => l, (_) => AppFailure('Photo upload failed'));
    return Left(failure);
  }

  final cloudPaths = ref.read(cloudPhotoPathsProvider);
  final submitted = await ref.read(editingRepositoryProvider).submitPhotos(
        PhotosSubmitRequestModel(
          transactionId: txId,
          photos: paths
              .map((local) => PhotoModel(
                    photoUrl: cloudPaths[local]!,
                    isSelected: false,
                    isEdited: false,
                    isUploaded: true,
                  ))
              .toList(),
        ),
      );
  debugPrint(
      '[cloud] photos/submit: ${submitted.fold((l) => 'GAGAL ${l.message}', (_) => 'OK')}');
  return submitted.map((_) => paths.length);
}

/// Kegagalan unggahan latar belakang yang sudah menyerah (null bila tidak ada). Menyimpan salinan data sesi
/// agar tombol "Coba lagi" bisa mengulang tanpa bergantung pada state yang sudah direset.
class CloudUploadFailure {
  const CloudUploadFailure({
    required this.message,
    required this.transactionCode,
    required this.transactionId,
    required this.localPaths,
  });

  final String message;
  final String transactionCode;
  final String transactionId;
  final List<String> localPaths;
}

final cloudUploadFailureProvider =
    StateProvider<CloudUploadFailure?>((ref) => null);

/// Unggah ulang semua foto JPEG/PNG yang ada di folder foto transaksi aktif.
/// Ini berguna saat proses upload sesi sebelumnya gagal atau aplikasi ditutup.
Future<Either<Failure, int>> uploadLocalTransactionPhotosToCloud(
  ProviderContainer ref, {
  required String folderPath,
}) async {
  if (isWebPlatform) {
    // Browser storage is served by the same-origin camera API, so enumerate and
    // read the active transaction through its HTTP endpoints instead of dart:io.
    final env = ref.read(configurationsNotifierProvider).environment;
    if (!env.cloudPhotos) {
      return Left(
          AppFailure('Aktifkan dan simpan mode foto cloud terlebih dahulu.'));
    }
    final transaction =
        ref.read(photoboothWorkflowViewmodelProvider).transaction;
    if (transaction.transactionId.isEmpty ||
        transaction.transactionCode.isEmpty) {
      return Left(
          AppFailure('Transaksi aktif tidak tersedia untuk upload ulang.'));
    }
    final listed = await ref.read(dedicatedCameraRepositoryProvider).imageList(
          folderPath,
        );
    if (listed.isLeft()) {
      return Left(listed.fold((failure) => failure,
          (_) => AppFailure('Tidak dapat membaca foto web.')));
    }
    final paths = listed
        .getOrElse((_) => const <String>[])
        .where((path) => const {'.jpg', '.jpeg', '.png'}
            .contains(p.extension(path).toLowerCase()))
        .toList()
      ..sort();
    if (paths.isEmpty)
      return Left(AppFailure('Tidak ada foto JPEG/PNG untuk transaksi ini.'));

    final camera = ref.read(dedicatedCameraRepositoryProvider);
    final cloud = ref.read(cloudPhotoRepositoryProvider);
    final known = ref.read(cloudPhotoPathsProvider);
    final uploads = await Future.wait(paths.map((path) async {
      final cached = known[path];
      if (cached != null) {
        return Right<Failure, MapEntry<String, String>>(MapEntry(path, cached));
      }
      final photo = await camera.preview(pathImage: path);
      return photo.fold(
        (failure) async => Left<Failure, MapEntry<String, String>>(failure),
        (image) async => (await cloud.upload(
          transactionId: transaction.transactionId,
          bytes: image.fileBytes,
        ))
            .map((uploaded) => MapEntry(path, uploaded.filePath)),
      );
    }));
    final succeeded = uploads
        .map((result) => result.fold((_) => null, (entry) => entry))
        .whereType<MapEntry<String, String>>();
    if (succeeded.isNotEmpty) {
      ref.read(cloudPhotoPathsProvider.notifier).update(
            (map) =>
                {...map, for (final entry in succeeded) entry.key: entry.value},
          );
    }
    final failed = uploads.firstWhereOrNull((result) => result.isLeft());
    if (failed != null) {
      return Left(failed.fold(
          (failure) => failure, (_) => AppFailure('Photo upload failed')));
    }
    final cloudPaths = ref.read(cloudPhotoPathsProvider);
    final submitted = await ref.read(editingRepositoryProvider).submitPhotos(
          PhotosSubmitRequestModel(
            transactionId: transaction.transactionId,
            photos: paths
                .map((path) => PhotoModel(
                      photoUrl: cloudPaths[path]!,
                      isSelected: false,
                      isEdited: false,
                      isUploaded: true,
                    ))
                .toList(),
          ),
        );
    return submitted.map((_) => paths.length);
  }

  if (!isLinuxPlatform && !isWindowsPlatform) {
    return Left(
        AppFailure('Upload folder lokal tidak tersedia di platform ini.'));
  }

  final env = ref.read(configurationsNotifierProvider).environment;
  if (!env.cloudPhotos) {
    return Left(
        AppFailure('Aktifkan dan simpan mode foto cloud terlebih dahulu.'));
  }

  try {
    final selectedFolder = Directory(folderPath);
    if (!await selectedFolder.exists()) {
      return Left(
          AppFailure('Folder yang dipilih tidak ditemukan: $folderPath'));
    }
    final activeCode = ref
        .read(photoboothWorkflowViewmodelProvider)
        .transaction
        .transactionCode
        .trim();
    final candidates = await _transactionPhotoFolders(selectedFolder);
    final matching = activeCode.isEmpty
        ? candidates
        : candidates
            .where(
                (folder) => p.basename(p.normalize(folder.path)) == activeCode)
            .toList();
    if (matching.length != 1) {
      return Left(AppFailure(
        activeCode.isEmpty
            ? 'Folder transaksi tidak dapat ditentukan. Pilih folder foto yang bernama kode transaksi.'
            : 'Folder dengan kode transaksi $activeCode tidak ditemukan di folder yang dipilih.',
      ));
    }
    final folder = matching.single;
    final transactionCode = p.basename(p.normalize(folder.path));

    // Muat transaksi dari server memakai kode pada nama folder. State lokal bisa
    // kosong saat halaman konfigurasi dibuka, walau transaksi masih TAKE_PICTURE.
    final device = ref.read(deviceNotifierProvider);
    if (device == null) {
      return Left(AppFailure('Konfigurasi perangkat belum tersedia.'));
    }
    final deviceConfig = ref.read(deviceConfigurationsNotifierProvider);
    final serviceTypeName = deviceConfig.serviceType?.serviceTypeName;
    final boothName = deviceConfig.boothName;
    if (boothName == null || serviceTypeName == null) {
      return Left(AppFailure(
          'Konfigurasi photobox atau jenis layanan belum tersedia.'));
    }
    final lookup =
        await ref.read(transactionScanRepositoryProvider).getTransaction(
              branchId: device.branchId,
              deviceId: device.deviceId,
              transactionCode: transactionCode,
              boothName: boothName,
              serviceType: serviceTypeName,
              currentProcess: TransactionStatus.takePicture,
            );
    if (lookup.isLeft()) {
      return Left(lookup.fold((failure) => failure,
          (_) => AppFailure('Transaksi tidak ditemukan.')));
    }
    final transaction = lookup.getOrElse((failure) => throw failure);
    if (transaction.transactionCode != transactionCode ||
        transaction.transactionStatus != TransactionStatus.takePicture) {
      return Left(AppFailure(
        'Kode transaksi pada folder tidak cocok dengan transaksi berstatus Take Picture.',
      ));
    }
    ref
        .read(photoboothWorkflowViewmodelProvider.notifier)
        .setTransaction(transaction);
    final transactionId = transaction.transactionId;

    final files = await folder
        .list(followLinks: false)
        .where((entity) => entity is File)
        .cast<File>()
        .where((file) => const {'.jpg', '.jpeg', '.png'}
            .contains(p.extension(file.path).toLowerCase()))
        .toList();
    files.sort((a, b) => a.path.compareTo(b.path));
    if (files.isEmpty)
      return Left(AppFailure('Tidak ada foto JPEG/PNG di folder transaksi.'));

    final cloud = ref.read(cloudPhotoRepositoryProvider);
    final existingPaths = ref.read(cloudPhotoPathsProvider);
    final uploads = await Future.wait(files.map((file) async {
      final cached = existingPaths[file.path];
      if (cached != null)
        return Right<Failure, MapEntry<String, String>>(
            MapEntry(file.path, cached));
      final uploaded = await cloud.upload(
        transactionId: transactionId,
        bytes: await file.readAsBytes(),
      );
      return uploaded.map((photo) => MapEntry(file.path, photo.filePath));
    }));

    final succeeded = uploads
        .map((result) => result.fold((_) => null, (entry) => entry))
        .whereType<MapEntry<String, String>>();
    if (succeeded.isNotEmpty) {
      ref.read(cloudPhotoPathsProvider.notifier).update(
            (paths) => {
              ...paths,
              for (final entry in succeeded) entry.key: entry.value
            },
          );
    }
    final failed = uploads.firstWhereOrNull((result) => result.isLeft());
    if (failed != null)
      return Left(failed.fold(
          (failure) => failure, (_) => AppFailure('Photo upload failed')));

    final cloudPaths = ref.read(cloudPhotoPathsProvider);
    final submitted = await ref.read(editingRepositoryProvider).submitPhotos(
          PhotosSubmitRequestModel(
            transactionId: transactionId,
            photos: files
                .map((file) => PhotoModel(
                      photoUrl: cloudPaths[file.path]!,
                      isSelected: false,
                      isEdited: false,
                      isUploaded: true,
                    ))
                .toList(),
          ),
        );
    return submitted.map((_) => files.length);
  } catch (error) {
    return Left(AppFailure('Gagal membaca folder foto lokal: $error'));
  }
}

/// Folder foto mengikuti pola `<Photos Path>/<tanggal>/<kode transaksi>`.
/// Pemilih folder boleh diarahkan langsung ke folder transaksi, folder tanggal,
/// atau akar Photos Path.
Future<List<Directory>> _transactionPhotoFolders(
    Directory selectedFolder) async {
  if (await _hasPhotos(selectedFolder)) return [selectedFolder];

  final candidates = <Directory>[];
  final firstLevel = <Directory>[];
  await for (final entity in selectedFolder.list(followLinks: false)) {
    if (entity is Directory) firstLevel.add(entity);
  }
  for (final directory in firstLevel) {
    if (await _hasPhotos(directory)) {
      candidates.add(directory);
      continue;
    }
    await for (final child in directory.list(followLinks: false)) {
      if (child is Directory && await _hasPhotos(child)) candidates.add(child);
    }
  }
  return candidates;
}

Future<bool> _hasPhotos(Directory directory) async {
  await for (final entity in directory.list(followLinks: false)) {
    if (entity is File &&
        const {'.jpg', '.jpeg', '.png'}
            .contains(p.extension(entity.path).toLowerCase())) {
      return true;
    }
  }
  return false;
}

/// Unggahan latar belakang yang sedang berjalan (null bila tidak ada). Layar pengedit menunggunya
/// sebelum `submitPhotos` supaya foto tidak terunggah dua kali.
Future<void>? pendingCloudUpload;

/// Mode cloud: unggah di latar belakang tanpa indikator, diulang otomatis (jeda 2/4/6 dtk) bila gagal,
/// lalu ubah status transaksi menjadi EDIT_PHOTO. Foto yang sudah terunggah dilewati pada percobaan ulang.
/// Semua input dibaca secara sinkron di awal, jadi aman walau halaman pengambilan foto sudah ditutup.
Future<void> startBackgroundCloudUpload(
  ProviderContainer container, {
  required String transactionCode,
  String? transactionId,
  List<String>? localPaths,
}) {
  // Salin data sesi SEKARANG (sinkron); percobaan ulang tidak boleh membaca state yang mungkin sudah direset.
  final capture = container.read(photosCaptureViewmodelProvider);
  final txId = transactionId ?? capture.transaction.transactionId;
  final statePaths =
      (localPaths ?? capture.capturedPhotoPaths.map((p) => p.filePath).toList())
          .where((p) => p.trim().isNotEmpty)
          .toList();
  container.read(cloudUploadFailureProvider.notifier).state = null;

  final job = () async {
    // Daftar di state bisa kosong padahal foto sudah tersimpan di disk (mis. pendaftaran ke server kamera lokal
    // gagal). Dalam kasus itu, pakai isi folder foto transaksi sebagai sumber kebenaran.
    final paths = await resolveSessionPhotoPaths(
      statePaths: statePaths,
      folderResolver: () =>
          container.read(photosFolderProvider(transactionCode)),
    );
    if (statePaths.isEmpty && paths.isNotEmpty) {
      debugPrint(
          '[cloud] state foto kosong; memakai ${paths.length} foto dari folder disk');
    }
    String lastError = 'Photo upload failed';
    for (var attempt = 1; attempt <= 4; attempt++) {
      final res = await uploadCapturedPhotosToCloud(container,
          transactionId: txId, localPaths: paths);
      if (res.isRight()) {
        final statusRes = await container
            .read(photoboothWorkflowRepositoryProvider)
            .updateNextStatus(
              transactionCode: transactionCode,
              nextStatus: NextStatus.editPhoto,
            );
        // Server menolak (mis. 409 foto belum terdaftar) atau gagal: jangan dianggap selesai. Foto yang sudah
        // terunggah dilewati pada percobaan berikutnya.
        if (statusRes.isRight()) return;
        lastError = statusRes.fold((l) => l.message, (_) => lastError);
        debugPrint(
            '[cloud] status EDIT_PHOTO gagal (percobaan $attempt/4): $lastError');
        await Future.delayed(Duration(seconds: attempt * 2));
        continue;
      }
      lastError = res.fold((l) => l.message, (_) => lastError);
      debugPrint(
          '[cloud] unggah latar belakang gagal (percobaan $attempt/4): $lastError');
      // 413 (foto terlalu besar) tidak akan berhasil dengan diulang.
      if (lastError.contains('413')) break;
      await Future.delayed(Duration(seconds: attempt * 2));
    }
    // Menyerah: status TIDAK diubah; beri tahu operator agar bisa mencoba lagi (lihat layar terima kasih).
    container.read(cloudUploadFailureProvider.notifier).state =
        CloudUploadFailure(
      message: lastError,
      transactionCode: transactionCode,
      transactionId: txId,
      localPaths: paths,
    );
  }();
  pendingCloudUpload = job.whenComplete(() => pendingCloudUpload = null);
  return pendingCloudUpload!;
}
