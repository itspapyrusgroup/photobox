import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/features/configurations/model/camera_status_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'configurations_repository.g.dart';

@riverpod
ConfigurationsRepository configurationsRepository(Ref ref) =>
    ConfigurationsRepository(ref);

class ConfigurationsRepository {
  const ConfigurationsRepository(this._ref);

  final Ref _ref;

  Future<Either<Failure, CameraStatusModel>> cameraStatus() async {
    final env = _ref.read(configurationsNotifierProvider).environment;

    return handleHttp(
      request: () => appHttp.get(
        Uri.parse('${env.cameraApiUrl}/api/camera/status'),
        headers: {'Accept': 'application/json'},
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
        final result = CameraStatusModelMapper.fromMap(data);
        return result;
      },
    );
  }

  Future<Either<Failure, List<String>>> printerList() async {
    final env = _ref.read(configurationsNotifierProvider).environment;

    return handleHttp(
      request: () => appHttp.post(
        Uri.parse('${env.bffApiUrl}/printer/list'),
        headers: {'Accept': 'application/json'},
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
        final result = data.map((item) => item.toString()).toList();
        return result;
      },
    );
  }
}
