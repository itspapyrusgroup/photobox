import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/utils/app_event_reporter.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/camera/models/camera_status_model.dart';
import 'package:papyrusphotobox/features/camera/repositories/dedicated_camera_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'camera_viewmodel.g.dart';

@riverpod
Stream<CameraStatusModel> getCameraStatus(Ref ref) async* {
  CameraStatusModel? last;
  var failures = 0;
  while (true) {
    final res = await ref.watch(dedicatedCameraRepositoryProvider).status();
    final next = res.fold((_) => null, (status) => status);
    if (next != null) {
      last = next;
      failures = 0;
      yield next;
      await Future.delayed(const Duration(seconds: 5));
    } else if (shouldKeepCameraStatus(
      hasPreviousStatus: last != null,
      consecutiveFailures: ++failures,
    )) {
      // One slow or failed poll (the camera is often busy right after a shot)
      // must not show the "camera disconnected" dialog. Keep the last good
      // status and poll again soon.
      debugPrint('[camera] status check failed ($failures); keeping state');
      yield last!;
      await Future.delayed(const Duration(seconds: 2));
    } else {
      final failure = res.fold((failure) => failure, (_) => null);
      if (failure != null) {
        appEventReporter?.reportError(
          type: 'camera_disconnected',
          message: '${failure.runtimeType}: ${failure.message} '
              '(setelah $failures pengecekan gagal berturut-turut)',
        );
      }
      yield res.fold((failure) => throw failure, (status) => status);
    }
  }
}

/// Jumlah kegagalan beruntun pengecekan status sebelum kamera dianggap putus.
const int kCameraStatusFailuresBeforeDisconnect = 3;

/// True bila kegagalan pengecekan status masih boleh diabaikan (status baik
/// sebelumnya dipertahankan); false bila sudah dianggap putus.
bool shouldKeepCameraStatus({
  required bool hasPreviousStatus,
  required int consecutiveFailures,
}) =>
    hasPreviousStatus &&
    consecutiveFailures < kCameraStatusFailuresBeforeDisconnect;

final linuxGPhoto2CameraModelProvider =
    StreamProvider.autoDispose<String?>((ref) async* {
  const camera = LinuxGPhoto2Camera();
  while (true) {
    try {
      yield (await camera.status()).model;
    } on HttpException catch (error) {
      debugPrint('[libgphoto2] Camera status check failed: $error');
      yield null;
    } on SocketException catch (error) {
      debugPrint('[libgphoto2] Camera HTTP service is unavailable: $error');
      yield null;
    } on FormatException catch (error) {
      debugPrint('[libgphoto2] Invalid camera status response: $error');
      yield null;
    }
    await Future<void>.delayed(const Duration(seconds: 5));
  }
});

@riverpod
class ReconnectCameraViewmodel extends _$ReconnectCameraViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, void>> reconnect() async {
    state = const AsyncLoading();

    final res = await ref.read(dedicatedCameraRepositoryProvider).firstCamera();

    ref.invalidate(getCameraStatusProvider);

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}

@riverpod
class CameraCaptureViewmodel extends _$CameraCaptureViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, PhotoPathModel>> capture({
    required String pathImage,
    required int sequence,
    CameraRotation rotation = CameraRotation.deg0,

    /// Reduces the image size.
    bool resize = true,
  }) async {
    state = const AsyncLoading();

    final res = await ref.read(dedicatedCameraRepositoryProvider).capture(
          pathImage: pathImage,
          sequence: sequence,
          rotation: rotation,
          resize: resize,
        );

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}
