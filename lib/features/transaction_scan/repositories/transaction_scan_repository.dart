import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_scan_repository.g.dart';

@riverpod
TransactionScanRepository transactionScanRepository(Ref ref) =>
    TransactionScanRepository(ref);

class TransactionScanRepository {
  final Ref _ref;

  const TransactionScanRepository(this._ref);

  /// For [TransactionStatus.takePicture], [boothName] and [serviceType] are required.
  Future<Either<Failure, TransactionModel>> getTransaction({
    required int branchId,
    required int deviceId,
    required String transactionCode,
    String? boothName,
    String? serviceType,
    required TransactionStatus currentProcess,
  }) async {
    assert(
      currentProcess != TransactionStatus.takePicture ||
          (boothName != null && serviceType != null),
      'boothName and serviceType are required when currentProcess is TransactionStatus.takePicture',
    );

    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.get(
        currentProcess == TransactionStatus.takePicture
            ? Uri.parse(
                '${env.bffApiUrl}/transaction/scan?branch_id=$branchId&transaction_code=$transactionCode&device_id=$deviceId&booth_name=$boothName&service_type=$serviceType&current_process=${currentProcess.toValue()}')
            : Uri.parse(
                '${env.bffApiUrl}/transaction/scan?branch_id=$branchId&transaction_code=$transactionCode&current_process=${currentProcess.toValue()}'),
        headers: {'Content-Type': 'application/json', ...headers},
      ),
      validate: (res) {
        if (res.statusCode == 404) {
          return Left(
            AppFailure(switch (currentProcess) {
              TransactionStatus.takePicture =>
                'Kode transaksi tidak ditemukan atau belum tersedia untuk photobox ini. Periksa kembali kode dan photobox, lalu coba lagi.',
              TransactionStatus.editPhoto =>
                'Transaksi tidak ditemukan atau belum memiliki foto untuk diedit. Periksa kode transaksi dan pastikan sesi foto sudah selesai.'
            }),
          );
        }
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = Map<String, dynamic>.from(
          resBodyMap['data'] as Map<String, dynamic>,
        );

        // Scan responses may expose photo paths using either the camera API's
        // file_path shape or the BFF's photo_url shape. Normalize both before
        // decoding so the editor can download photos from backdated folders.
        final rawPhotos = data['photos'];
        if (rawPhotos is List) {
          data['photos'] = rawPhotos
              .map((photo) {
                if (photo is String) {
                  return {'filePath': photo};
                }
                if (photo is Map) {
                  final photoData = Map<String, dynamic>.from(photo);
                  final filePath = photoData['filePath'] ??
                      photoData['file_path'] ??
                      photoData['photoUrl'] ??
                      photoData['photo_url'] ??
                      photoData['path'];
                  if (filePath is String && filePath.trim().isNotEmpty) {
                    return {'filePath': filePath};
                  }
                }
                return null;
              })
              .whereType<Map<String, String>>()
              .toList();
        }

        final result = TransactionModelMapper.fromMap(data);
        return result;
      },
    );
  }
}
