import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:collection/collection.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/repositories/photobooth_workflow_repository.dart';
import 'package:papyrusphotobox/features/camera/repositories/dedicated_camera_repository.dart';
import 'package:papyrusphotobox/features/editing/model/photos_submit_request_model.dart';
import 'package:papyrusphotobox/features/editing/repositories/cloud_photo_repository.dart';
import 'package:papyrusphotobox/features/editing/repositories/editing_repository.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

/// Mode cloud: unggah semua foto hasil pengambilan ke BFF (S3) lalu daftarkan ke server
/// (`photos/submit`, is_uploaded=true) supaya tab pengedit bisa memuatnya lewat kode transaksi.
/// Dipanggil di PC pengambil foto sebelum status transaksi menjadi EDIT_PHOTO.
/// Mengembalikan jumlah foto terunggah (0 bila mode cloud mati atau tidak ada foto).
Future<Either<Failure, int>> uploadCapturedPhotosToCloud(
    ProviderContainer ref) async {
  final env = ref.read(configurationsNotifierProvider).environment;
  debugPrint('[cloud] akhir sesi foto: cloudPhotos=${env.cloudPhotos} bffApiUrl=${env.bffApiUrl}');
  if (!env.cloudPhotos) return const Right(0);

  final capture = ref.read(photosCaptureViewmodelProvider);
  final transactionId = capture.transaction.transactionId;
  final localPaths = capture.capturedPhotoPaths
      .map((p) => p.filePath)
      .where((p) => p.trim().isNotEmpty)
      .toList();
  debugPrint('[cloud] capturedPhotoPaths=${capture.capturedPhotoPaths.length} tidak-kosong=${localPaths.length}');
  if (localPaths.isEmpty) return const Right(0);

  final camera = ref.read(dedicatedCameraRepositoryProvider);
  final cloud = ref.read(cloudPhotoRepositoryProvider);
  final known = ref.read(cloudPhotoPathsProvider);

  final uploads = await Future.wait(localPaths.map((local) async {
    // Foto yang sudah pernah diunggah (mis. percobaan sebelumnya) tidak diunggah ulang.
    final existing = known[local];
    if (existing != null) {
      return Right<Failure, MapEntry<String, String>>(MapEntry(local, existing));
    }
    final original = await camera.preview(pathImage: local);
    return await original.fold(
      (l) async => Left<Failure, MapEntry<String, String>>(l),
      (r) async {
        final uploaded =
            await cloud.upload(transactionId: transactionId, bytes: r.fileBytes);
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

  debugPrint('[cloud] unggah selesai: ${uploads.where((e) => e.isRight()).length}/${uploads.length} berhasil');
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
          transactionId: transactionId,
          photos: localPaths
              .map((local) => PhotoModel(
                    photoUrl: cloudPaths[local]!,
                    isSelected: false,
                    isEdited: false,
                    isUploaded: true,
                  ))
              .toList(),
        ),
      );
  debugPrint('[cloud] photos/submit: ${submitted.fold((l) => 'GAGAL ${l.message}', (_) => 'OK')}');
  return submitted.map((_) => localPaths.length);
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
}) {
  final job = () async {
    for (var attempt = 1; attempt <= 4; attempt++) {
      final res = await uploadCapturedPhotosToCloud(container);
      if (res.isRight()) {
        await container
            .read(photoboothWorkflowRepositoryProvider)
            .updateNextStatus(
              transactionCode: transactionCode,
              nextStatus: NextStatus.editPhoto,
            );
        return;
      }
      debugPrint('[cloud] unggah latar belakang gagal (percobaan $attempt/4)');
      await Future.delayed(Duration(seconds: attempt * 2));
    }
  }();
  pendingCloudUpload = job.whenComplete(() => pendingCloudUpload = null);
  return pendingCloudUpload!;
}
