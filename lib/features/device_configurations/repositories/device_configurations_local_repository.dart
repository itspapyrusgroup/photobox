import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/model/device_configurations_model.dart';
import 'package:papyrusphotobox/core/providers/shared_prefs_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_configurations_local_repository.g.dart';

@riverpod
DeviceConfigurationsLocalRepository deviceConfigurationsLocalRepository(
        Ref ref) =>
    DeviceConfigurationsLocalRepository(ref);

class DeviceConfigurationsLocalRepository {
  const DeviceConfigurationsLocalRepository(this._ref);

  final Ref _ref;

  Future<void> saveDeviceConfigurationsToStorage(
    DeviceConfigurationsModel? deviceConfigurations,
  ) async {
    debugPrint(
        'saveDeviceConfigurationsToStorage ${deviceConfigurations?.toJson()}');

    if (deviceConfigurations != null) {
      await _ref
          .read(sharedPrefsNotifierProvider)
          ?.setString('deviceConfigurations', deviceConfigurations.toJson());
    } else {
      await _ref
          .read(sharedPrefsNotifierProvider)
          ?.remove('deviceConfigurations');
    }
  }

  DeviceConfigurationsModel? getDeviceConfigurationsInStorage() {
    final deviceConfigurations = _ref
        .read(sharedPrefsNotifierProvider)
        ?.getString('deviceConfigurations');
    if (kDebugMode) {
      debugPrint('getDeviceConfigurationsInStorage $deviceConfigurations');
    }

    if (deviceConfigurations != null) {
      return DeviceConfigurationsModelMapper.fromJson(deviceConfigurations);
    }

    return null;
  }
}
