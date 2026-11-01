import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/features/configurations/model/device_model.dart';
import 'package:papyrusphotobox/features/configurations/model/environment_model.dart';

part 'configurations_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class ConfigurationsModel with ConfigurationsModelMappable {
  const ConfigurationsModel({
    this.environment = const EnvironmentModel(),
    this.cameraRotationDegrees = 0,
    this.usedCamera,
    this.usedPrinter,
  });

  final EnvironmentModel environment;
  final int cameraRotationDegrees;
  final CameraModel? usedCamera;
  final String? usedPrinter;
}
