import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:papyrusphotobox/core/utils/app_event_reporter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/photos_folder.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/utils/temp_file.dart';
import 'package:papyrusphotobox/core/utils/image.dart' as image_utils;
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/camera/repositories/dedicated_camera_repository.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/camera/windows_edsdk_camera.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/editing/repositories/cloud_photo_repository.dart';
import 'package:papyrusphotobox/features/photos_capture/model/photos_capture_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/local_session_photos.dart';
import 'package:papyrusphotobox/features/system_status/repository/system_status_repository.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:path/path.dart' as p;

part 'photos_capture_viewmodel.g.dart';

@riverpod
Future<List<String>> getImageList(Ref ref, String folderPath) async {
  final res =
      await ref.watch(dedicatedCameraRepositoryProvider).imageList(folderPath);
  return res.fold((l) => throw l, (r) => r);
}

@riverpod
Future<PhotoFileModel?> getPhotoBytes(Ref ref, String? filePath) async {
  if (filePath == null) return null;

  // Foto booth tersimpan di disk PC ini: baca langsung, jangan lewat Camera API URL di Configurations. Bila URL itu
  // salah/tak terjangkau (mis. https), pratinjau dan daftar foto kosong padahal foto tetap terunggah ke cloud.
  final localBytes = await readLocalPhotoBytes(filePath);
  if (localBytes != null) {
    return PhotoFileModel(
      filePath: filePath,
      fileBytes: await image_utils.scaleDownImage(localBytes, 1200),
    );
  }

  final res = await ref
      .read(dedicatedCameraRepositoryProvider)
      .preview(pathImage: filePath, resizeTo: 1200);
  return res.fold((l) => throw l, (r) => r);
}

final webGPhoto2CameraConnectedProvider = StateProvider<bool>((ref) => false);
final windowsEdsdkCameraConnectedProvider = StateProvider<bool>((ref) => false);
final captureErrorProvider = StateProvider<String?>((ref) => null);

final linuxGPhoto2CameraStatusProvider =
    StreamProvider.autoDispose<bool>((ref) async* {
  const camera = LinuxGPhoto2Camera();
  while (true) {
    try {
      yield await camera.isAvailable();
    } on HttpException catch (error) {
      debugPrint('[libgphoto2] Camera HTTP status check failed: $error');
      yield false;
    } on SocketException catch (error) {
      debugPrint('[libgphoto2] Camera HTTP service is unavailable: $error');
      yield false;
    }
    await Future.delayed(const Duration(seconds: 5));
  }
});

@riverpod
Stream<bool> getDedicatedCameraStatus(Ref ref) async* {
  while (true) {
    try {
      final res = await ref.watch(dedicatedCameraRepositoryProvider).status();
      yield res.fold((l) => throw l, (r) => r.connected);
    } catch (e) {
      yield false;
    }
    await Future.delayed(const Duration(seconds: 5));
  }
}

@riverpod
class PhotosCaptureViewmodel extends _$PhotosCaptureViewmodel {
  CameraRotation _cameraRotation = CameraRotation.deg0;

  Timer? _captureTimer;
  Timer? _previewTimer;
  Timer? _sessionTimer;
  Stopwatch? _captureToPreviewStopwatch;
  String? _captureTimingPhotoPath;

  final _oneSecond = Env.APP_ENV == 'development'
      ? const Duration(milliseconds: 500)
      : const Duration(seconds: 1);
  int _currentCaptureTimerSeconds = 0;
  int _currentPreviewTimerSeconds = 0;
  int _currentSessionTimerSeconds = 0;

  @override
  PhotosCaptureViewmodelStateModel build() {
    ref.onDispose(() {
      disposeCamera();
      _sessionTimer?.cancel();
      _captureTimer?.cancel();
      _previewTimer?.cancel();
    });

    _cameraRotation = ref
        .watch(configurationsViewmodelProvider.select((s) => s.cameraRotation));

    final transaction = ref.watch(
        photoboothWorkflowViewmodelProvider.select((v) => v.transaction));

    return _initialState.copyWith(
      transaction: transaction,
      photosQuota: transaction.serviceSettings.maxPhotos,
      sessionTimerSeconds: transaction.serviceSettings.sessionTimeout,
      captureTimerSeconds: transaction.serviceSettings.captureDelay,
      previewTimerSeconds: transaction.serviceSettings.previewTimeout,
      remainingRetake: transaction.serviceSettings.retryLimit,
      continuousCapturing: transaction.serviceSettings.continuousCapturing,
    );
  }

  void startCameraListener() {
    if (isLinuxPlatform || isWebPlatform || isWindowsPlatform) return;
    ref.listen(getCameraStatusProvider, (_, next) {
      if (next.isLoading) return;
      if (next.hasError) {
        pauseSession();
      }
    });
  }

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      throw Exception('No cameras available');
    }

    state = state.copyWith(
      camController: CameraController(
        cameras.first,
        // `max` asks the camera for its largest stream, which can be very
        // expensive to process on low-end devices. `high` keeps capture
        // quality suitable for the booth while reducing CPU and memory load.
        ResolutionPreset.high,
        enableAudio: false,
      ),
    );

    final isInitialized = state.camController?.value.isInitialized == true;
    if (isInitialized) {
      print('Camera is already initialized');
      return;
    }
    try {
      await state.camController!.initialize();
    } on CameraException catch (e) {
      print('Failed to initialize camera: ${e.description}');
    }
  }

  Future<void> disposeCamera() async {
    await state.camController?.dispose();
  }

  void startSessionTimer({bool resumeSession = false}) {
    if (!resumeSession && state.isSessionActive) return;

    final retryLimit = state.transaction.serviceSettings.retryLimit;

    _currentSessionTimerSeconds = resumeSession
        ? state.remainingSessionSeconds
        : state.sessionTimerSeconds;
    state = state.copyWith(
      remainingSessionSeconds: _currentSessionTimerSeconds,
      remainingRetake: retryLimit,
    );

    _sessionTimer = Timer.periodic(_oneSecond, (timer) {
      _currentSessionTimerSeconds--;
      state = state.copyWith(
        remainingSessionSeconds: _currentSessionTimerSeconds,
      );

      if (_currentSessionTimerSeconds <= 0) {
        endSession();
      }
    });
  }

  void pauseSession() {
    _sessionTimer?.cancel();
    cancelCaptureTimer();
    cancelPreviewTimer();
    state = state.copyWith(isCapturing: false);
  }

  void endSession() {
    _sessionTimer?.cancel();
    cancelCaptureTimer();
    cancelPreviewTimer();
    state = state.copyWith(
      remainingSessionSeconds: 0,
    );
  }

  Future<Uint8List?> _takePhotoWithIntegratedCamera() async {
    if (state.camController!.value.isTakingPicture) {
      debugPrint(
          '[_takePhotoWithIntegratedCamera()] Stopped because it is already taking photo');
      return null;
    }

    try {
      final xFile = await state.camController!.takePicture();
      final bytes = await xFile.readAsBytes();

      // Delete the file because it will no longer be used
      await deleteTemporaryFile(xFile.path);

      return bytes;
    } on CameraException catch (e) {
      debugPrint(
          '[_takePhotoWithIntegratedCamera()] CameraException: ${e.description ?? e.code}');
    }

    return null;
  }

  Future<PhotoPathModel?> _takePhotoWithDedicatedCamera() async {
    final photosPath =
        ref.read(photosFolderProvider(state.transaction.transactionCode));
    final res = await ref.read(dedicatedCameraRepositoryProvider).capture(
          pathImage: photosPath,
          sequence: state.capturedPhotoPaths.length,
          rotation: _cameraRotation,
          // Keep the camera original for editing and final canvas export.
          resize: false,
        );

    // Proposal to handle camera disconnected in the middle of photos capture session.
    // return res.fold(
    //   (l) {
    //     // Trigers a ref.listen to show alert dialog which shows message about
    //     // the issue and action button to rerun startCaptureWithTimer().
    //     ref.invalidate(dedicatedCameraRepositoryProvider);
    //     return Left(l);
    //   },
    //   (image) async {
    //     final resized = await scaleDownImage(image, newHeight: 480);
    //     return resized;
    //   },
    // );

    return res.fold((l) => throw l, (image) => image);
  }

  Future<PhotoPathModel> _takePhotoWithLinuxGPhoto2Camera() async {
    final photosPath =
        ref.refresh(photosFolderProvider(state.transaction.transactionCode));
    final filename =
        '${state.transaction.transactionCode}_${state.capturedPhotoPaths.length}';

    // With no rotation, let libgphoto2 save the camera file directly. This
    // avoids copying the full-resolution photo over MethodChannel and then
    // uploading it back to the local camera API.
    if (_cameraRotation.degrees == 0) {
      final directory = Directory(photosPath);
      await directory.create(recursive: true);
      try {
        final filePath = await const LinuxGPhoto2Camera().capturePhotoToFile(
          directory: directory.absolute.path,
          filename: filename,
        );
        return PhotoPathModel(filePath: filePath);
      } on MissingPluginException {
        // A hot restart keeps the old native runner loaded. Continue using the
        // byte-based path until the Linux runner is fully rebuilt.
        debugPrint(
          '[PhotosCaptureViewmodel] Native direct-save method is unavailable; '
          'using the compatibility capture path.',
        );
      }
    }

    final image = await const LinuxGPhoto2Camera().capturePhoto();
    var extension = image.filename.split('.').last.toLowerCase();
    if (!{'jpg', 'jpeg', 'png'}.contains(extension)) {
      throw UnsupportedError(
        'Set the camera image quality to JPEG before capturing.',
      );
    }

    var bytes = image.bytes;
    if (_cameraRotation.degrees != 0) {
      final rotated =
          _cameraRotation.degrees == 90 || _cameraRotation.degrees == 270
              ? await image_utils.rotateImageToPortrait(
                  bytes,
                  _cameraRotation.degrees,
                  sourceExtension: extension,
                )
              : await image_utils.rotateImage(bytes, _cameraRotation.degrees);
      if (rotated == null) {
        throw StateError('Could not rotate the captured camera image.');
      }
      bytes = rotated;
      if (_cameraRotation.degrees == 180) extension = 'png';
    }

    final result =
        await ref.read(dedicatedCameraRepositoryProvider).uploadImage(
              path: photosPath,
              filename: filename,
              bytes: bytes,
              fileExtension: extension,
            );
    return result.fold((failure) => throw failure, (photo) => photo);
  }

  Future<PhotoPathModel> _takePhotoWithWebGPhoto2Camera() async {
    final image = await const WebGPhoto2Camera().captureImage();
    var extension = image.filename.split('.').last.toLowerCase();
    if (!{'jpg', 'jpeg', 'png'}.contains(extension)) {
      throw UnsupportedError(
        'Camera must capture JPEG or PNG images for web upload.',
      );
    }

    var bytes = image.bytes;
    if (_cameraRotation.degrees != 0) {
      final rotated =
          _cameraRotation.degrees == 90 || _cameraRotation.degrees == 270
              ? await image_utils.rotateImageToPortrait(
                  bytes,
                  _cameraRotation.degrees,
                  sourceExtension: extension,
                )
              : await image_utils.rotateImage(bytes, _cameraRotation.degrees);
      if (rotated == null) {
        throw StateError('Could not rotate the captured camera image.');
      }
      bytes = rotated;
      if (_cameraRotation.degrees == 180) extension = 'png';
    }

    final photosPath =
        ref.read(photosFolderProvider(state.transaction.transactionCode));
    final filename =
        '${state.transaction.transactionCode}_${state.capturedPhotoPaths.length}';
    final result =
        await ref.read(dedicatedCameraRepositoryProvider).uploadImage(
              path: photosPath,
              filename: filename,
              bytes: bytes,
              fileExtension: extension,
            );
    final photo = result.fold((failure) => throw failure, (photo) => photo);

    // The same-origin Camera API is the Web equivalent of Linux's configured
    // photo folder and is required for preview and the later S3 upload. A
    // browser-selected folder is only an optional extra copy.
    try {
      await const WebGPhoto2Camera().savePhotoLocally(
        path: photosPath,
        filename: '$filename.$extension',
        bytes: bytes,
      );
    } catch (error) {
      debugPrint('[Web camera] Optional local copy was skipped: $error');
    }
    return photo;
  }

  Future<PhotoPathModel> _takePhotoWithWindowsEdsdkCamera() async {
    final image = await const WindowsEdsdkCamera().captureImage();
    var extension = image.filename.split('.').last.toLowerCase();
    if (!{'jpg', 'jpeg', 'png'}.contains(extension)) {
      throw UnsupportedError(
        'Set the Canon camera image quality to JPEG before capturing.',
      );
    }

    var bytes = image.bytes;
    if (_cameraRotation.degrees != 0) {
      final rotated =
          _cameraRotation.degrees == 90 || _cameraRotation.degrees == 270
              ? await image_utils.rotateImageToPortrait(
                  bytes,
                  _cameraRotation.degrees,
                  sourceExtension: extension,
                )
              : await image_utils.rotateImage(bytes, _cameraRotation.degrees);
      if (rotated == null) {
        throw StateError('Could not rotate the captured Canon image.');
      }
      bytes = rotated;
      if (_cameraRotation.degrees == 180) extension = 'png';
    }

    final photosPath =
        ref.read(photosFolderProvider(state.transaction.transactionCode));
    final filename =
        '${state.transaction.transactionCode}_${state.capturedPhotoPaths.length}';
    final directory = Directory(photosPath);
    await directory.create(recursive: true);
    final file = File(p.join(directory.absolute.path, '$filename.$extension'));
    await file.writeAsBytes(bytes, flush: true);
    return PhotoPathModel(filePath: file.absolute.path);
  }

  Future<void> capture() async {
    if (!state.isSessionActive) return;
    if (state.isPhotosQuotaReached) return;
    if (!_isInternetConnected) {
      throw StateError(
        'Internet terputus. Sambungkan internet sebelum mengambil foto.',
      );
    }

    _captureToPreviewStopwatch = Stopwatch()..start();
    _captureTimingPhotoPath = null;

    final useLinuxGPhoto2Camera = isLinuxPlatform &&
        ref.read(linuxGPhoto2CameraStatusProvider).valueOrNull == true;
    final useDedicatedCamera = !isWebPlatform &&
        !useLinuxGPhoto2Camera &&
        ref.read(getDedicatedCameraStatusProvider).valueOrNull == true;

    final newPhotoPaths = isWindowsPlatform
        ? await _takePhotoWithWindowsEdsdkCamera()
        : useLinuxGPhoto2Camera
            ? await _takePhotoWithLinuxGPhoto2Camera()
            : useDedicatedCamera
                ? await _takePhotoWithDedicatedCamera()
                : isWebPlatform
                    ? await _takePhotoWithWebGPhoto2Camera()
                    : const PhotoPathModel(filePath: '');

    if (newPhotoPaths == null) return;

    // Foto baru menimpa path lokal yang sama (folder per kode transaksi, nama berurutan): buang
    // catatan unggahan lama untuk path ini supaya foto baru ikut diunggah ke cloud, bukan memakai
    // path cloud dari sesi sebelumnya (kode transaksi yang sama dipakai ulang).
    if (newPhotoPaths.filePath.isNotEmpty) {
      ref.read(cloudPhotoPathsProvider.notifier).update(
            (m) => Map.of(m)..remove(newPhotoPaths.filePath),
          );
    }

    final oldPhotoPaths = state.capturedPhotoPaths;
    _captureTimingPhotoPath = newPhotoPaths.filePath;
    debugPrint(
      '[CaptureTiming] shutter-to-saved: '
      '${_captureToPreviewStopwatch?.elapsedMilliseconds ?? 0} ms',
    );
    state = state.copyWith(
      capturedPhotoPaths: [...oldPhotoPaths, newPhotoPaths],
      isCapturing: false,
    );
  }

  void startCaptureWithTimer() async {
    if (!state.isSessionActive) return;
    if (state.isCaptureCountdownRunning) return;
    if (state.isPhotosQuotaReached) return;
    if (!_isInternetConnected) {
      ref.read(captureErrorProvider.notifier).state =
          'Internet terputus. Sambungkan internet sebelum mengambil foto.';
      return;
    }

    ref.read(captureErrorProvider.notifier).state = null;
    _currentCaptureTimerSeconds = state.captureTimerSeconds;
    state =
        state.copyWith(remainingCaptureSeconds: _currentCaptureTimerSeconds);

    _captureTimer = Timer.periodic(_oneSecond, (timer) async {
      _currentCaptureTimerSeconds--;
      state = state.copyWith(
        remainingCaptureSeconds: _currentCaptureTimerSeconds,
      );

      if (_currentCaptureTimerSeconds <= 0) {
        _captureTimer?.cancel();
        state = state.copyWith(
          remainingCaptureSeconds: 0,
          isCapturing: true,
        );

        try {
          await capture();
          startPreviewing();
        } catch (error, stackTrace) {
          debugPrint(
            '[PhotosCaptureViewmodel] Photo capture failed: $error\n$stackTrace',
          );
          state = state.copyWith(isCapturing: false);
          _captureToPreviewStopwatch = null;
          _captureTimingPhotoPath = null;
          ref.read(captureErrorProvider.notifier).state =
              'Photo capture failed: $error';
          appEventReporter?.reportError(
            type: 'camera_capture_failed',
            message: '$error',
            stack: '$stackTrace',
          );
        }
      }
    });
  }

  bool get _isInternetConnected =>
      ref
          .read(networkStatusViewmodelProvider(NetworkType.internet))
          .valueOrNull
          ?.isConnected ==
      true;

  void recaptureLastPhoto() {
    if (!state.isSessionActive) return;
    if (state.capturedPhotoPaths.isEmpty) return;
    if (state.isRetakeQuotaReached) return;

    final newPhotoPaths = [...state.capturedPhotoPaths]..removeLast();
    final newRemainingRetake = state.remainingRetake - 1;

    state = state.copyWith(
      capturedPhotoPaths: newPhotoPaths,
      remainingRetake: newRemainingRetake,
    );

    cancelCaptureTimer();
    cancelPreviewTimer();

    startCaptureWithTimer();
  }

  void cancelCaptureTimer() {
    _captureTimer?.cancel();
    state = state.copyWith(
      remainingCaptureSeconds: 0,
    );
  }

  void startPreviewing() {
    if (state.isPreviewing || state.capturedPhotoPaths.isEmpty) return;

    debugPrint(
      '[CaptureTiming] shutter-to-preview-dialog: '
      '${_captureToPreviewStopwatch?.elapsedMilliseconds ?? 0} ms',
    );

    _currentPreviewTimerSeconds = state.previewTimerSeconds;
    state = state.copyWith(
      remainingPreviewSeconds: _currentPreviewTimerSeconds,
    );

    _previewTimer = Timer.periodic(_oneSecond, (timer) {
      _currentPreviewTimerSeconds--;
      state = state.copyWith(
        remainingPreviewSeconds: _currentPreviewTimerSeconds,
      );

      if (_currentPreviewTimerSeconds <= 0) {
        _previewTimer?.cancel();
        state = state.copyWith(
          remainingPreviewSeconds: 0,
        );

        if (state.continuousCapturing) {
          startCaptureWithTimer();
        }
      }
    });
  }

  void onPreviewImageRendered(String imagePath) {
    if (_captureTimingPhotoPath != imagePath) return;
    final stopwatch = _captureToPreviewStopwatch;
    if (stopwatch == null) return;

    debugPrint(
      '[CaptureTiming] shutter-to-preview-image: '
      '${stopwatch.elapsedMilliseconds} ms',
    );
    _captureToPreviewStopwatch = null;
    _captureTimingPhotoPath = null;
  }

  void stopPreviewing() {
    cancelPreviewTimer();
    if (state.continuousCapturing) {
      startCaptureWithTimer();
    }
  }

  void cancelPreviewTimer() {
    _previewTimer?.cancel();
    state = state.copyWith(
      remainingPreviewSeconds: 0,
    );
  }

  void reset() {
    _sessionTimer?.cancel();
    cancelCaptureTimer();
    cancelPreviewTimer();
    state = _initialState;
  }

  final _initialState = const PhotosCaptureViewmodelStateModel(
    transaction: TransactionModel(
      transactionId: '',
      transactionCode: '',
      transactionStatus: TransactionStatus.takePicture,
      customerName: '',
      customerEmail: '',
      customerInstagram: '',
      customerPhone: '',
      customerId: '',
      packageId: 0,
      addonPrints: [],
      defaultPrints: PhotoPrintModel(
        printType: PrintType.photoPaper,
        quantity: 0,
      ),
      branchId: 0,
      serviceSettings: ServiceSettingsModel(
        maxPhotos: null,
        sessionTimeout: 0,
        captureDelay: 0,
        continuousCapturing: false,
        previewTimeout: 0,
        retryLimit: 0,
        editablePhotos: 0,
        canvasSize: '',
        editDuration: 0,
        selectLimit: 0,
      ),
      photos: [],
    ),
    camController: null,
    sessionTimerSeconds: 10 * 60,
    captureTimerSeconds: 10,
    previewTimerSeconds: 5,
    photosQuota: null,
    capturedPhotoPaths: [],
    remainingSessionSeconds: 0,
    remainingCaptureSeconds: 0,
    remainingPreviewSeconds: 0,
    remainingRetake: 0,
    continuousCapturing: false,
    isCapturing: false,
  );
}
