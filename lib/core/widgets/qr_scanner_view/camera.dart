import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:camera/camera.dart';
import 'package:collection/collection.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/utils/temp_file.dart';
import 'package:switch_camera/switch_camera.dart' as switch_camera;

class Camera {
  CameraController? _universal;
  switch_camera.Camera? _linux;

  Camera() {
    if (isLinuxPlatform) {
      _linux = switch_camera.Camera();
    } else {}
  }

  bool get isInitialized {
    if (isLinuxPlatform) {
      return _linux != null;
    } else {
      return _universal?.value.isInitialized ?? false;
    }
  }

  Future<void> initCamera() async {
    try {
      if (isLinuxPlatform) {
        final cameras = _linux!.getDevices(5);
        _linux!.release();
        _linux!.open(cameras[0]);
      } else {
        final cameras = await availableCameras();
        final frontCamera = cameras.firstWhereOrNull(
          (c) => c.lensDirection == CameraLensDirection.front,
        );
        _universal = CameraController(
          frontCamera ?? cameras[0],
          ResolutionPreset.medium,
        );
        await _universal!.initialize();
      }
    } catch (e) {
      print('[Camera] Error initializing camera: $e');
      rethrow;
    }
  }

  void disposeCamera() {
    if (isLinuxPlatform) {
      _linux?.dispose();
    } else {
      _universal?.dispose();
    }
  }

  Future<ui.Image> capture() async {
    if (isLinuxPlatform) {
      if (_linux == null) {
        throw Exception(
          '[Camera] Failed capturing because camera is not initialized.',
        );
      }

      final base64 = _linux!.captureFrame();
      final image = await convertBase64ToUiImage(base64Encode(base64));
      return image;
    } else {
      if (_universal == null) {
        throw Exception(
          '[Camera] Failed capturing because camera is not initialized.',
        );
      }

      final xFile = await _universal!.takePicture();
      ui.Image image = await convertXFileToUiImage(xFile);
      await deleteTemporaryFile(xFile.path);
      return image;
    }
  }

  Future<Uint8List> captureAsBytes() async {
    if (_linux == null) {
      throw Exception(
        '[Camera] Failed capturing because camera is not initialized.',
      );
    }

    final bytes = _linux!.captureFrame();
    return bytes;
  }

  Stream<Uint8List> streamFrames() {
    try {
      return _linux!.streamFrames();
    } catch (e) {
      throw Exception(
        '[Camera] Failed streaming frames because camera is not initialized.',
      );
    }
  }
}
