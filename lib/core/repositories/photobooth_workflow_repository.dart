import 'dart:convert';

import 'package:dart_mappable/dart_mappable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photobooth_workflow_repository.g.dart';
part 'photobooth_workflow_repository.mapper.dart';

/// Represents the next status of the customer.
///
/// TAKE_PICTURE: Customer is ready to take photos.
///
/// EDIT_PHOTO: Customer is ready to edit the photos.
///
/// READY_TO_PRINT: Customer is ready to print the canvases.
///
/// COMPLETED: Entire workflow is comopleted.
@MappableEnum(caseStyle: CaseStyle.upperSnakeCase)
enum NextStatus { takePicture, editPhoto, readyToPrint, completed }

@riverpod
PhotoboothWorkflowRepository photoboothWorkflowRepository(Ref ref) =>
    PhotoboothWorkflowRepository(ref);

class PhotoboothWorkflowRepository {
  const PhotoboothWorkflowRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, Map<String, dynamic>>> updateNextStatus({
    required String transactionCode,
    required NextStatus nextStatus,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.put(
        Uri.parse(
            '${env.bffApiUrl}/transaction/updateStatus?transaction_code=$transactionCode&next_status=${nextStatus.toValue()}'),
        headers: {'Content-Type': 'application/json', ...headers},
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          debugPrint('[updateNextStatus()] res.body ${res.body}');
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as Map<String, dynamic>);
        return data;

        // {
        //   "booth_name": null,
        //   "branch_id": 29,
        //   "created_at": "2025-04-23T01:32:39.592118",
        //   "customer_id": "6a5a7d57-418d-4d49-92d1-4b98ebe762e8",
        //   "device_ip": "192.168.1.4",
        //   "id": "df4c7cb5-0fb8-411c-b25c-722a7e3837b6",
        //   "name": "Paket Basic 1 Cetakan",
        //   "package_id": 117,
        //   "payment_channel": "BNI",
        //   "payment_date": "2025-04-22T18:33:06",
        //   "payment_processed_by": null,
        //   "payment_processor_id": null,
        //   "payment_status": "PAID",
        //   "service_type": null,
        //   "total_price": 140000,
        //   "transaction_category": "PACKAGE",
        //   "transaction_code": "CR784537",
        //   "transaction_status": "TAKE_PICTURE",
        //   "updated_at": "2025-04-23T01:33:08.720337"
        // }
      },
    );
  }
}
