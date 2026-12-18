import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:papyrusphotobox/core/utils/app_event_reporter.dart';
import 'package:papyrusphotobox/core/utils/image.dart' as image_utils;
import 'package:path/path.dart' as p;

class LinuxGPhoto2HttpServer {
  LinuxGPhoto2HttpServer._();

  static const int port = 8080;
  static const _channel = MethodChannel('papyrusphotobox/linux_gphoto2_camera');
  static HttpServer? _server;

  // Selama stream preview berjalan, status kamera dilayani dari cache agar
  // panggilan USB (gp_camera_get_summary) tidak berebut kunci dengan
  // capture_preview dan membuat preview berhenti sesaat tiap polling.
  static int _activePreviewStreams = 0;
  static int _previewGeneration = 0;
  static HttpResponse? _activePreviewResponse;
  static Map<String, Object?>? _cachedStatusBody;

  /// Live view dibatasi ~15 FPS. 30 FPS terus-menerus membuat USB dan kamera sibuk tanpa henti (kamera panas, jepret
  /// berebut dengan preview) padahal 15 FPS sudah cukup halus untuk bercermin.
  static const _previewFrameInterval = Duration(milliseconds: 66);
  static const _maxConsecutivePreviewErrors = 5;
  static const _previewRetryDelay = Duration(milliseconds: 200);
  static const _previewJpegQuality = 80;

  static Future<void> start() async {
    if (_server != null) return;

    try {
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
    } on SocketException catch (error) {
      throw StateError(
        'Could not start the libgphoto2 HTTP server on '
        '127.0.0.1:$port: ${error.message}',
      );
    }

    final server = _server!;
    server.listen(
      (request) => unawaited(_handleRequest(request)),
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('[libgphoto2 HTTP] Server error: $error');
      },
    );
    debugPrint('[libgphoto2 HTTP] Listening on 127.0.0.1:$port');
  }

  static Future<void> _handleRequest(HttpRequest request) async {
    try {
      if (request.method == 'GET' && request.uri.path == '/api/camera/status') {
        final cached = _cachedStatusBody;
        if (_activePreviewStreams > 0 && cached != null) {
          await _sendJson(request.response, HttpStatus.ok, cached);
          return;
        }
        final available = await _isAvailable();
        final cameraModel = available ? await _cameraModel() : '';
        final statusBody = <String, Object?>{
          'data': {
            'connected': available,
            'camera': {
              'storage_devices_summary': '',
              'device_property_summary': '',
              'vendor_extension_id': '',
              'display_formats': '',
              'serial_number': '',
              'version': '',
              'vendor_extension_description': '',
              'manufacturer': '',
              'device_capabilities': '',
              'model': cameraModel,
              'capture_formats': '',
            },
          },
          'message': 'success',
          'status': HttpStatus.ok,
        };
        _cachedStatusBody = available ? statusBody : null;
        await _sendJson(request.response, HttpStatus.ok, statusBody);
        return;
      }

      if (request.method == 'GET' &&
          request.uri.path == '/api/camera/preview') {
        final bytes = await _capturePreview();
        await _sendImage(request.response, bytes);
        return;
      }

      if (request.method == 'GET' &&
          request.uri.path == '/api/camera/image/preview') {
        await _sendPhotoPreview(request);
        return;
      }

      if (request.method == 'GET' &&
          request.uri.path == '/api/camera/image/list') {
        await _sendPhotoList(request);
        return;
      }

      if (request.method == 'POST' && request.uri.path == '/api/upload') {
        await _saveUploadedImage(request);
        return;
      }

      if (request.method == 'POST' &&
          request.uri.path == '/api/camera/capture') {
        final image = await _capturePhoto();
        request.response.headers.set('x-camera-filename', image.filename);
        await _sendImage(request.response, image.bytes, image.filename);
        return;
      }

      if (request.method == 'GET' && request.uri.path == '/stream') {
        await _streamPreview(request);
        return;
      }

      if (request.method == 'POST' && request.uri.path == '/api/camera/first') {
        final available = await _isAvailable();
        await _sendJson(
          request.response,
          available ? HttpStatus.ok : HttpStatus.serviceUnavailable,
          {
            'data': {'connected': available},
            'message': available ? 'success' : 'No camera is connected.',
            'status': available ? HttpStatus.ok : HttpStatus.serviceUnavailable,
          },
        );
        return;
      }

      if (request.method == 'POST' && request.uri.path == '/api/camera/close') {
        await _channel.invokeMethod<void>('close');
        await _sendJson(request.response, HttpStatus.ok, {
          'message': 'success',
          'status': HttpStatus.ok,
        });
        return;
      }

      await _sendJson(request.response, HttpStatus.notFound, {
        'message': 'Unknown camera endpoint.',
        'status': HttpStatus.notFound,
      });
    } on PlatformException catch (error) {
      debugPrint('[libgphoto2 HTTP] ${error.code}: ${error.message}');
      await _sendJson(request.response, HttpStatus.serviceUnavailable, {
        'message': error.message ?? error.code,
        'status': HttpStatus.serviceUnavailable,
      });
    } on FormatException catch (error) {
      await _sendJson(request.response, HttpStatus.badRequest, {
        'message': error.message,
        'status': HttpStatus.badRequest,
      });
    } on FileSystemException catch (error) {
      final path = error.path;
      final message = path == null
          ? error.osError?.message ?? error.message
          : 'Cannot write "$path": '
              '${error.osError?.message ?? error.message}';
      debugPrint('[libgphoto2 HTTP] Photo storage failed: $message');
      await _sendJson(request.response, HttpStatus.internalServerError, {
        'message': message,
        'status': HttpStatus.internalServerError,
      });
    }
  }

  static Future<void> _saveUploadedImage(HttpRequest request) async {
    final path = request.uri.queryParameters['path'];
    final filename = request.uri.queryParameters['filename'];
    final requestedExtension = request.uri.queryParameters['extension']
        ?.toLowerCase()
        .replaceFirst(RegExp(r'^\.'), '');
    if (path == null || path.trim().isEmpty) {
      throw const FormatException('Photo upload path is missing.');
    }
    if (filename == null ||
        filename.isEmpty ||
        filename == '.' ||
        filename == '..' ||
        p.basename(filename) != filename ||
        filename.contains(r'\')) {
      throw const FormatException('Photo upload filename is invalid.');
    }

    final builder = await request.fold<BytesBuilder>(
      BytesBuilder(copy: false),
      (builder, chunk) => builder..add(chunk),
    );
    final uploaded = _extractUploadedImage(
      request.headers.contentType,
      builder.takeBytes(),
    );
    final extension = requestedExtension ??
        uploaded.extension ??
        _extensionFromContentType(request.headers.contentType);
    if (extension == null ||
        !const {'jpg', 'jpeg', 'png'}.contains(extension)) {
      throw FormatException(
        'Photo upload extension is unsupported: ${extension ?? '(missing)'}.',
      );
    }
    final bytes = uploaded.bytes;
    if (bytes.isEmpty) {
      throw const FormatException('Uploaded photo is empty.');
    }

    final directory = Directory(path);
    await directory.create(recursive: true);
    final file = File(
      p.join(directory.absolute.path, '$filename.$extension'),
    );
    await file.writeAsBytes(bytes, flush: true);
    await _sendJson(request.response, HttpStatus.created, {
      'data': {'filePath': file.path},
      'message': 'success',
      'status': HttpStatus.created,
    });
  }

  static ({Uint8List bytes, String? extension}) _extractUploadedImage(
    ContentType? contentType,
    Uint8List body,
  ) {
    if (contentType?.primaryType != 'multipart' ||
        contentType?.subType != 'form-data') {
      return (bytes: body, extension: null);
    }

    final boundary = contentType?.parameters['boundary'];
    if (boundary == null || boundary.isEmpty) {
      throw const FormatException('Multipart upload boundary is missing.');
    }
    final marker = ascii.encode('--$boundary');
    final headerSeparator = [13, 10, 13, 10];
    final nextBoundary = ascii.encode('\r\n--$boundary');
    var partStart = _indexOfSequence(body, marker, 0);

    while (partStart >= 0) {
      var headerStart = partStart + marker.length;
      if (headerStart + 1 >= body.length ||
          body[headerStart] != 13 ||
          body[headerStart + 1] != 10) {
        break;
      }
      headerStart += 2;

      final headerEnd = _indexOfSequence(body, headerSeparator, headerStart);
      if (headerEnd < 0) break;
      final headers = latin1.decode(body.sublist(headerStart, headerEnd));
      final dataStart = headerEnd + headerSeparator.length;
      final dataEnd = _indexOfSequence(body, nextBoundary, dataStart);
      if (dataEnd < 0) break;

      final filename = RegExp(
        r'filename="([^"]+)"',
        caseSensitive: false,
      ).firstMatch(headers)?.group(1);
      if (filename != null) {
        final extension =
            p.extension(filename).replaceFirst('.', '').toLowerCase();
        return (
          bytes: Uint8List.sublistView(body, dataStart, dataEnd),
          extension: extension.isEmpty ? null : extension,
        );
      }

      partStart = _indexOfSequence(body, marker, dataEnd + 2);
    }

    throw const FormatException('Multipart upload contains no image file.');
  }

  static int _indexOfSequence(List<int> bytes, List<int> sequence, int start) {
    for (var index = start; index <= bytes.length - sequence.length; index++) {
      var matches = true;
      for (var offset = 0; offset < sequence.length; offset++) {
        if (bytes[index + offset] != sequence[offset]) {
          matches = false;
          break;
        }
      }
      if (matches) return index;
    }
    return -1;
  }

  static String? _extensionFromContentType(ContentType? contentType) {
    if (contentType?.primaryType != 'image') return null;
    return switch (contentType?.subType) {
      'jpeg' || 'jpg' => 'jpg',
      'png' => 'png',
      _ => null,
    };
  }

  static Future<void> _sendPhotoPreview(HttpRequest request) async {
    final path = request.uri.queryParameters['pathImage'];
    if (path == null || path.isEmpty) {
      throw const FormatException('pathImage is required.');
    }
    final file = File(path);
    if (!await file.exists()) {
      await _sendJson(request.response, HttpStatus.notFound, {
        'message': 'Photo was not found.',
        'status': HttpStatus.notFound,
      });
      return;
    }
    await _sendImage(request.response, await file.readAsBytes(), file.path);
  }

  static Future<void> _sendPhotoList(HttpRequest request) async {
    final path = request.uri.queryParameters['pathImage'];
    if (path == null || path.isEmpty) {
      throw const FormatException('pathImage is required.');
    }

    final directory = Directory(path);
    final paths = <String>[];
    if (await directory.exists()) {
      await for (final entity in directory.list(followLinks: false)) {
        if (entity is File && _isSupportedImage(entity.path)) {
          paths.add(entity.absolute.path);
        }
      }
    }
    paths.sort();
    await _sendJson(request.response, HttpStatus.ok, {
      'data': paths.map((path) => {'filePath': path}).toList(),
      'message': 'success',
      'status': HttpStatus.ok,
    });
  }

  static bool _isSupportedImage(String path) =>
      const {'.jpg', '.jpeg', '.png'}.contains(p.extension(path).toLowerCase());

  static Future<void> _streamPreview(HttpRequest request) async {
    final rotation = int.tryParse(
      request.uri.queryParameters['rotation'] ?? '0',
    );
    if (rotation == null || !const [0, 90, 180, 270].contains(rotation)) {
      await _sendJson(request.response, HttpStatus.badRequest, {
        'message': 'rotation must be 0, 90, 180, or 270.',
        'status': HttpStatus.badRequest,
      });
      return;
    }

    final cachedData = _cachedStatusBody?['data'];
    final cameraWasRecentlyAvailable =
        cachedData is Map && cachedData['connected'] == true;
    try {
      // The status provider has already checked the camera before the
      // viewfinder opens. Reusing that result avoids a second USB round-trip
      // before the first frame (and after every shutter pause).
      if (!cameraWasRecentlyAvailable && !await _isAvailable()) {
        await _sendJson(request.response, HttpStatus.serviceUnavailable, {
          'message': 'No libgphoto2 camera is connected.',
          'status': HttpStatus.serviceUnavailable,
        });
        return;
      }
    } on PlatformException catch (error) {
      await _sendJson(request.response, HttpStatus.serviceUnavailable, {
        'message': error.message ?? error.code,
        'status': HttpStatus.serviceUnavailable,
      });
      return;
    }

    final response = request.response;
    response.statusCode = HttpStatus.ok;
    response.headers.contentType = ContentType(
      'multipart',
      'x-mixed-replace',
      parameters: {'boundary': 'frame'},
    );
    response.headers.set('Cache-Control', 'no-store');

    final streamGeneration = ++_previewGeneration;
    _activePreviewStreams++;
    final previousResponse = _activePreviewResponse;
    if (previousResponse != null) {
      // A new viewer replaces any stale MJPEG client. Without this, a client
      // that disconnects during capturePreview can keep competing for the
      // camera and make the stream progressively slower after each shot.
      unawaited(_closePreviewResponse(previousResponse));
    }
    _activePreviewResponse = response;
    var frames = 0;
    var consecutiveFrameErrors = 0;
    final fpsWatch = Stopwatch()..start();
    try {
      while (true) {
        if (streamGeneration != _previewGeneration) break;
        final frameWatch = Stopwatch()..start();
        Uint8List bytes;
        try {
          bytes = await _capturePreview();
          consecutiveFrameErrors = 0;
        } on PlatformException catch (error) {
          // Satu frame gagal (kamera sibuk sesaat setelah jepret, USB tersendat) tidak boleh menghentikan live view
          // untuk selamanya. Coba lagi beberapa kali dengan jeda; baru berhenti bila gagal terus.
          consecutiveFrameErrors++;
          if (consecutiveFrameErrors >= _maxConsecutivePreviewErrors) rethrow;
          debugPrint('[libgphoto2 HTTP] Preview frame failed '
              '($consecutiveFrameErrors/$_maxConsecutivePreviewErrors): '
              '${error.message}');
          await Future<void>.delayed(_previewRetryDelay * consecutiveFrameErrors);
          continue;
        }
        if (streamGeneration != _previewGeneration) break;
        if (kDebugMode && ++frames % 100 == 0) {
          final fps = 100000 / fpsWatch.elapsedMilliseconds;
          debugPrint('[libgphoto2 HTTP] Preview ${fps.toStringAsFixed(1)} FPS, '
              'streams=$_activePreviewStreams, last frame ${bytes.length} bytes');
          fpsWatch.reset();
        }
        if (rotation != 0) {
          // JPEG, bukan PNG: mengodekan PNG tiap frame sangat berat di CPU dan frame-nya jauh lebih besar.
          final rotated = await image_utils.rotateImage(
            bytes,
            rotation,
            jpegQuality: _previewJpegQuality,
          );
          if (rotated == null) {
            throw const FormatException('Could not rotate camera preview.');
          }
          bytes = rotated;
        }
        response.write('--frame\r\n');
        response.write('Content-Type: image/jpeg\r\n');
        response.write('Content-Length: ${bytes.length}\r\n\r\n');
        response.add(bytes);
        response.write('\r\n');
        await response.flush();
        // Pace the stream at up to 30 FPS without adding a full extra frame
        // delay when capture or transfer already took most of the interval.
        final remainingFrameTime = _previewFrameInterval - frameWatch.elapsed;
        if (remainingFrameTime > Duration.zero) {
          await Future<void>.delayed(remainingFrameTime);
        }
      }
    } on PlatformException catch (error) {
      debugPrint('[libgphoto2 HTTP] Preview stream stopped: ${error.message}');
      appEventReporter?.reportError(
        type: 'camera_preview_stopped',
        message: error.message ?? error.code,
      );
    } on HttpException {
      debugPrint('[libgphoto2 HTTP] Preview client disconnected.');
    } on SocketException {
      debugPrint('[libgphoto2 HTTP] Preview client disconnected.');
    } on StateError {
      // Closing/replacing an MJPEG response can race with the next frame write.
      debugPrint('[libgphoto2 HTTP] Preview client disconnected.');
    } on FormatException catch (error) {
      debugPrint('[libgphoto2 HTTP] Preview stream stopped: ${error.message}');
    } finally {
      _activePreviewStreams--;
      if (identical(_activePreviewResponse, response)) {
        _activePreviewResponse = null;
      }
      await _closePreviewResponse(response);
    }
  }

  static Future<bool> _isAvailable() async {
    final available = await _channel.invokeMethod<bool>('isAvailable');
    if (available == null) {
      throw const FormatException('libgphoto2 returned no camera status.');
    }
    return available;
  }

  static Future<String> _cameraModel() async {
    final model = await _channel.invokeMethod<String>('getCameraModel');
    if (model == null || model.isEmpty) {
      throw const FormatException('libgphoto2 returned no camera model.');
    }
    return model;
  }

  static Future<Uint8List> _capturePreview() async {
    final bytes = await _channel.invokeMethod<Uint8List>('capturePreview');
    if (bytes == null || bytes.isEmpty) {
      throw const FormatException(
        'libgphoto2 returned an empty camera preview.',
      );
    }
    return bytes;
  }

  static Future<void> _closePreviewResponse(HttpResponse response) async {
    try {
      await response.close();
    } catch (_) {
      // It may already be closed by the client or its stream cleanup.
    }
  }

  static Future<({Uint8List bytes, String filename})> _capturePhoto() async {
    final result =
        await _channel.invokeMapMethod<String, Object?>('capturePhoto');
    final bytes = result?['bytes'];
    final filename = result?['filename'];
    if (bytes is! Uint8List || bytes.isEmpty || filename is! String) {
      throw const FormatException(
        'libgphoto2 returned an invalid captured image.',
      );
    }
    return (bytes: bytes, filename: filename);
  }

  static Future<void> _sendImage(
    HttpResponse response,
    Uint8List bytes, [
    String? filename,
  ]) async {
    final extension = filename?.split('.').last.toLowerCase();
    response.statusCode = HttpStatus.ok;
    response.headers.contentType = extension == 'png'
        ? ContentType('image', 'png')
        : ContentType('image', 'jpeg');
    response.headers.set('Content-Length', bytes.length);
    response.add(bytes);
    await response.close();
  }

  static Future<void> _sendJson(
    HttpResponse response,
    int statusCode,
    Map<String, Object?> body,
  ) async {
    response.statusCode = statusCode;
    response.headers.contentType = ContentType.json;
    response.write(jsonEncode(body));
    await response.close();
  }
}
