import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:http_parser/http_parser.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/image.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/camera/linux_gphoto2_http_server.dart';
import 'package:papyrusphotobox/features/camera/models/camera_status_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dedicated_camera_repository.g.dart';

@riverpod
DedicatedCameraRepository dedicatedCameraRepository(Ref ref) =>
    DedicatedCameraRepository(ref);

class DedicatedCameraRepository {
  const DedicatedCameraRepository(this._ref);

  final Ref _ref;

  /// Returns file path.
  Future<Either<Failure, PhotoPathModel>> capture({
    required String pathImage,
    required int sequence,
    CameraRotation rotation = CameraRotation.deg0,

    /// Reduces the image size.
    bool resize = true,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final cameraApiUrl = _cameraApiUrl(env.cameraApiUrl);

    return handleHttp(
      request: () => appHttp.get(
        Uri.parse(
          '$cameraApiUrl/api/camera/capture?pathImage=$pathImage&sequence=$sequence&rotate=${rotation.degrees}&resize=$resize',
        ),
        headers: {
          'Accept': 'application/json',
        },
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as Map<String, dynamic>);
        final result = PhotoPathModelMapper.fromMap(data);
        return result;
      },
    );
  }

  Future<Either<Failure, PhotoFileModel>> captureToByte({
    required String pathImage,
    required int sequence,
    CameraRotation rotation = CameraRotation.deg0,

    /// Reduces the image size.
    bool resize = true,
  }) async {
    final res = await capture(
      pathImage: pathImage,
      sequence: sequence,
      rotation: rotation,
      resize: resize,
    );
    return res.fold(
      (l) => Left(l),
      (photo) => preview(pathImage: photo.filePath),
    );
  }

  Future<Either<Failure, PhotoFileModel>> preview({
    required String pathImage,
    int? resizeTo,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final cameraApiUrl = _cameraApiUrl(env.cameraApiUrl);

    return handleHttp(
      request: () => appHttp.get(
        Uri.parse(
          '$cameraApiUrl/api/camera/image/preview?pathImage=$pathImage',
        ),
        headers: {
          'Accept': 'application/json',
        },
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) async => PhotoFileModel(
        filePath: pathImage,
        fileBytes: resizeTo != null
            ? await scaleDownImage(res.bodyBytes, resizeTo)
            : res.bodyBytes,
      ),
    );
  }

  /// Returns file paths of images.
  Future<Either<Failure, List<String>>> imageList(String pathImage) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final cameraApiUrl = _cameraApiUrl(env.cameraApiUrl);

    return handleHttp(
      request: () => appHttp.get(
        Uri.parse(
          '$cameraApiUrl/api/camera/image/list?pathImage=$pathImage',
        ),
        headers: {
          'Accept': 'application/json',
        },
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as List<dynamic>);
        final result = data.map((e) => e['filePath'] as String).toList();
        return result;
      },
    );
  }

  Future<Either<Failure, PhotoPathModel>> uploadImage({
    required String path,
    required String filename,
    required Uint8List bytes,
    String fileField = 'file',
    String? fileExtension,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final cameraApiUrl = _cameraApiUrl(env.cameraApiUrl);
    final cameraApiUri = Uri.parse(cameraApiUrl);
    final usesLocalPhotoApi = (isLinuxPlatform || isWebPlatform) &&
        const {'127.0.0.1', 'localhost', '::1'}.contains(cameraApiUri.host) &&
        cameraApiUri.port == LinuxGPhoto2HttpServer.port;

    return handleHttp(
      request: () async {
        final String effectiveFilename = fileExtension != null
            ? '$filename.$fileExtension'
            : '$filename.jpg';
        final MediaType effectiveMediaType = switch (fileExtension) {
          'jpg' || 'jpeg' => MediaType('image', 'jpeg'),
          'png' => MediaType('image', 'png'),
          _ => MediaType('image', 'jpeg'),
        };

        final uploadUri = Uri.parse('$cameraApiUrl/api/upload');
        if (usesLocalPhotoApi) {
          final extension = fileExtension?.toLowerCase() ?? 'jpg';
          final uri = uploadUri.replace(queryParameters: {
            'path': path,
            'filename': filename,
            'extension': extension,
          });
          return appHttp.post(
            uri,
            headers: {
              'Accept': 'application/json',
              'Content-Type': effectiveMediaType.toString(),
            },
            body: bytes,
          );
        }

        final uri = uploadUri.replace(queryParameters: {
          'path': path,
          'filename': filename,
        });
        final req = http.MultipartRequest('POST', uri)
          ..headers['Accept'] = 'application/json'
          ..headers['Content-Type'] = 'multipart/form-data';
        final multipartFile = http.MultipartFile.fromBytes(
          fileField,
          bytes,
          filename: effectiveFilename,
          contentType: effectiveMediaType,
        );

        req.files.add(multipartFile);

        final streamedRes = await appHttp.send(req);
        final res = await http.Response.fromStream(streamedRes);
        return res;
      },
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = resBodyMap['data'] as Map<String, dynamic>;
        final result = PhotoPathModelMapper.fromMap(data);
        return result;
      },
    );
  }

  Future<Either<Failure, CameraStatusModel>> status() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final cameraApiUrl = _cameraApiUrl(env.cameraApiUrl);

    return handleHttp(
      request: () => appHttp.get(
        Uri.parse('$cameraApiUrl/api/camera/status'),
        headers: {
          'Accept': 'application/json',
        },
      ),
      validate: (res) {
        // Error
        // {
        //   "timestamp": "2025-04-04T19:34:26.152+00:00",
        //   "status": 500,
        //   "error": "Internal Server Error",
        //   "path": "/api/camera/status"
        // }
        // Success
        // {
        //   "data": {
        //     "connected": true
        //   },
        //   "message": "success",
        //   "status": 200
        // }
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as Map<String, dynamic>);
        final result = CameraStatusModelMapper.fromMap(data);
        return result;
      },
    );
  }

  /// Connects to the first available camera.
  Future<Either<Failure, void>> firstCamera() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final cameraApiUrl = _cameraApiUrl(env.cameraApiUrl);

    return handleHttp(
      request: () => appHttp.post(
        Uri.parse('$cameraApiUrl/api/camera/first'),
        headers: {'Accept': 'application/json'},
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) => null,
    );
  }
}

String _cameraApiUrl(String configuredUrl) {
  if (!isWebPlatform) return configuredUrl;

  final configuredUri = Uri.tryParse(configuredUrl);
  final appUri = Uri.base;
  final isConfiguredLoopback = configuredUri != null &&
      const {'127.0.0.1', 'localhost', '::1'}.contains(configuredUri.host) &&
      configuredUri.port == LinuxGPhoto2HttpServer.port;
  if (isConfiguredLoopback &&
      appUri.port == LinuxGPhoto2HttpServer.port &&
      const {'127.0.0.1', 'localhost', '::1'}.contains(appUri.host)) {
    return appUri.replace(path: '', query: null, fragment: null).toString();
  }
  return configuredUrl;
}
