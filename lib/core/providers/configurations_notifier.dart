import 'package:papyrusphotobox/core/model/configurations_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'configurations_notifier.g.dart';

@Riverpod(keepAlive: true)
class ConfigurationsNotifier extends _$ConfigurationsNotifier {
  @override
  ConfigurationsModel build() {
    return const ConfigurationsModel();
  }

  void setConfigurations(ConfigurationsModel configurations) {
    state = configurations;
  }
}
