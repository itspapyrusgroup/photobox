import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'promotion_repository.g.dart';

@riverpod
PromotionRepository promotionRepository(Ref ref) => PromotionRepository(ref);

class PromotionRepository {
  const PromotionRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, List<PromotionModel>>> getPromotions() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);
    final branchId = _ref.read(branchNotifierProvider)?.branchId;

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "table_name": "promotions",
          "skip": 0,
          "limit": 100,
          "filter": {
            "status": "eq:ACTIVE",
            "type": "VOUCHER",
            "promotion_branches.branch_id": branchId,
          },
          "sort": {},
          "include_relations": true,
          "relation_properties": [
            {"table": "promotion_branches"}
          ]
        }),
      ),
      validate: (res) {
        if (res.statusCode == 404) return const Right([]);
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data']['data'] as List<dynamic>);
        final result =
            data.map((e) => PromotionModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }

  Future<Either<Failure, PromotionModel>> getPromotionByCode(
    String code,
    int branchId,
    String customerPhone,
    String customerEmail,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/product/voucherCode'),
        headers: {'Content-Type': 'application/json', ...headers},
        body: jsonEncode({
          "voucher_code": code,
          "branch_id": branchId,
          "customer_phone": customerPhone,
          "customer_email": customerEmail,
        }),
      ),
      validate: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final isValid = resBodyMap['data']['isValid'];
        if (!isValid) {
          return Left(AppFailure(resBodyMap['message']));
        }
        if (res.statusCode < 200 || res.statusCode >= 300) {
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = (resBodyMap['data'] as Map<String, dynamic>);
        final result = PromotionModelMapper.fromMap(data);
        return result;
      },
    );
  }
}
