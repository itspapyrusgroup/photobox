import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/features/configurations/model/environment_model.dart';

part 'configurations_viewmodel_state_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class ConfigurationsViewmodelStateModel
    with ConfigurationsViewmodelStateModelMappable {
  const ConfigurationsViewmodelStateModel({
    required this.environment,
    this.cameraRotation = CameraRotation.deg0,
    this.usedPrinter,
    required this.ui,
  });

  final EnvironmentModel environment;
  final CameraRotation cameraRotation;
  final String? usedPrinter;
  final UiModel ui;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class UiModel with UiModelMappable {
  const UiModel({
    required this.activeTabIndex,
  });

  final int activeTabIndex;
}
