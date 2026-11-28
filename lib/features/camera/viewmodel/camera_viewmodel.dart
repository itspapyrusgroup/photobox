import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/camera/models/camera_status_model.dart';
import 'package:papyrusphotobox/features/camera/repositories/dedicated_camera_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'camera_viewmodel.g.dart';

@riverpod
Stream<CameraStatusModel> getCameraStatus(Ref ref) async* {
  while (true) {
    final res = await ref.watch(dedicatedCameraRepositoryProvider).status();
    yield res.fold((l) => throw l, (r) => r);
    await Future.delayed(const Duration(seconds: 5));
  }
}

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
