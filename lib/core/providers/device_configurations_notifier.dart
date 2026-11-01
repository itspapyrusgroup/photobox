import 'package:papyrusphotobox/core/model/device_configurations_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_configurations_notifier.g.dart';

@Riverpod(keepAlive: true)
class DeviceConfigurationsNotifier extends _$DeviceConfigurationsNotifier {
  @override
  DeviceConfigurationsModel build() {
    return const DeviceConfigurationsModel();
  }

  void setDeviceConfigurations(DeviceConfigurationsModel boothConfiguration) {
    state = boothConfiguration;
  }
}
