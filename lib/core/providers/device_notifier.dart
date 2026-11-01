import 'package:papyrusphotobox/core/model/device_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_notifier.g.dart';

@Riverpod(keepAlive: true)
class DeviceNotifier extends _$DeviceNotifier {
  @override
  DeviceModel? build() {
    return null;
  }

  void setDevice(DeviceModel? device) {
    state = device;
  }
}
