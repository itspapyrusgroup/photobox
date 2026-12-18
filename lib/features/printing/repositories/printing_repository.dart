import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/printed_photo_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/printing/models/photos_print_request_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'printing_repository.g.dart';

@riverpod
PrintingRepository printingRepository(Ref ref) => PrintingRepository(ref);

class PrintingRepository {
  const PrintingRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, List<String>>> printerList() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () => appHttp.post(
        Uri.parse('${env.bffApiUrl}/printer/list'),
        headers: {'Accept': 'application/json', ...headers},
      ),
      validate: (res) {
        debugPrint('[printerList] ${res.body}');
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as List<dynamic>);
        final result = data.map((item) => item.toString()).toList();
        return result;
      },
    );
  }

  Future<Either<Failure, List<PrintedPhotoModel>>> photosPrint(
    PhotosPrintRequestModel photosPrintRequest,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    debugPrint(photosPrintRequest.toJson());
    if (kDebugMode) await Future.delayed(const Duration(seconds: 3));

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/transaction/photos/print'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: photosPrintRequest.toJson(),
      ),
      validate: (res) {
        debugPrint('[photosPrint] ${res.body}');
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as List<dynamic>);
        final result =
            data.map((e) => PrintedPhotoModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }

  Future<Either<Failure, void>> completePhotoPrint({
    required String id,
    required String transactionPhotoId,
    required String path,
    required String transactionId,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/transaction/photos/print/complete'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          'id': id,
          'transaction_photo_id': transactionPhotoId,
          'path': path,
          'transaction_id': transactionId,
        }),
      ),
      validate: (res) {
        debugPrint('[completePhotoPrint] ${res.body}');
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
