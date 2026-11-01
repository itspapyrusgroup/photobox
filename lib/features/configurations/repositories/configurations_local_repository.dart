import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/model/configurations_model.dart';
import 'package:papyrusphotobox/core/providers/shared_prefs_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'configurations_local_repository.g.dart';

@riverpod
ConfigurationsLocalRepository configurationsLocalRepository(Ref ref) {
  return ConfigurationsLocalRepository(ref);
}

class ConfigurationsLocalRepository {
  const ConfigurationsLocalRepository(this._ref);

  final Ref _ref;

  Future<void> saveConfigurationsToStorage(
    ConfigurationsModel configurations,
  ) async {
    if (kDebugMode) {
      debugPrint('saveConfigurationsToStorage ${configurations.toJson()}');
    }

    await _ref
        .read(sharedPrefsNotifierProvider)
        ?.setString('configurations', configurations.toJson());
  }

  ConfigurationsModel getConfigurationsInStorage() {
    final configurations =
        _ref.read(sharedPrefsNotifierProvider)?.getString('configurations');
    if (kDebugMode) {
      debugPrint('getConfigurationsInStorage $configurations');
    }

    if (configurations != null) {
      return ConfigurationsModelMapper.fromJson(configurations);
    }

    return const ConfigurationsModel();
  }
}
