import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/payment_status_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/order/model/payment_methods_model.dart';
import 'package:papyrusphotobox/features/order/model/service_package_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service_package_repository.g.dart';

@riverpod
ServicePackageRepository servicePackageRepository(Ref ref) =>
    ServicePackageRepository(ref);

class ServicePackageRepository {
  const ServicePackageRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, List<ServicePackageModel>>> getServicePackages(
    int branchId,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.get(
        Uri.parse(
          '${env.bffApiUrl}/product/servicePackages?branch_id=$branchId',
        ),
        headers: {'Content-Type': 'application/json', ...headers},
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
        return data.map((e) => ServicePackageModelMapper.fromMap(e)).toList();
      },
    );
  }

  Future<Either<Failure, PaymentMethodsModel>> getPaymentMethods(
    int branchId,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.get(
        Uri.parse('${env.bffApiUrl}/payment/methods?branch_id=$branchId'),
        headers: {'Content-Type': 'application/json', ...headers},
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
        return PaymentMethodsModelMapper.fromMap(data);
      },
    );
  }

  Future<Either<Failure, PaymentStatusModel>> getPaymentStatus(
    int branchId,
    String referenceId,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.get(
        Uri.parse(
          '${env.bffApiUrl}/payment/request/status?branch_id=$branchId&reference_id=$referenceId',
        ),
        headers: {'Content-Type': 'application/json', ...headers},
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
        final data = resBodyMap['data'] as Map<String, dynamic>;
        final result = PaymentStatusModelMapper.fromMap(data);
        return result;
      },
    );
  }
}
