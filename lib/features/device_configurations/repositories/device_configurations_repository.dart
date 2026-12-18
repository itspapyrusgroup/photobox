import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/service_page_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_configurations_repository.g.dart';

@riverpod
DeviceConfigurationsRepository deviceConfigurationsRepository(Ref ref) =>
    DeviceConfigurationsRepository(ref);

class DeviceConfigurationsRepository {
  const DeviceConfigurationsRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, List<ServicePageModel>>> getServicePages() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async => await appHttp.post(
        Uri.parse('${env.bffApiUrl}/dynamic/list'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: jsonEncode({
          "table_name": "service_pages",
          "skip": 0,
          "limit": 100,
        }),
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
        final data = (resBodyMap['data']['data'] as List<dynamic>);
        final result =
            data.map((e) => ServicePageModelMapper.fromMap(e)).toList();
        return result;
      },
    );
  }
}
