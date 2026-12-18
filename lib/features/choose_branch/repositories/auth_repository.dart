import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/choose_branch/model/device_activation_response_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) => AuthRepository(ref);

class AuthRepository {
  const AuthRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, DeviceActivationResponseModel>> activateDevice({
    required int branchCode,
    required int verificationCode,
  }) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    return handleHttp(
      request: () async {
        final uri =
            Uri.parse('${env.bffApiUrl}/configuration/device/activation');
        final request = http.MultipartRequest('POST', uri)
          ..headers['Accept'] = '*/*'
          ..headers['X-API-Key'] = env.bffApiKey
          ..headers['X-Referer'] = headers['X-Referer']!
          ..fields['branch_code'] = branchCode.toString()
          ..fields['verification_code'] = verificationCode.toString();

        final res = await appHttp.send(request);
        final http.Response response = await http.Response.fromStream(res);
        return response;
      },
      validate: (res) {
        if (res.statusCode == 401) {
          return Left(ServerFailure('Unauthorized HTTP request'));
        }
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          final data = resBodyMap['data'] as Map<String, dynamic>?;
          final result = data?['result'] as String? ?? resBodyMap['message'];
          return Left(ServerFailure(result));
        }
        return null;
      },
      parse: (res) {
        final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
        final data = resBodyMap['data'] as Map<String, dynamic>;
        final result = DeviceActivationResponseModelMapper.fromMap(data);
        return result;
      },
    );
  }
}
