// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'configurations_viewmodel_state_model.dart';

class ConfigurationsViewmodelStateModelMapper
    extends ClassMapperBase<ConfigurationsViewmodelStateModel> {
  ConfigurationsViewmodelStateModelMapper._();

  static ConfigurationsViewmodelStateModelMapper? _instance;
  static ConfigurationsViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = ConfigurationsViewmodelStateModelMapper._());
      EnvironmentModelMapper.ensureInitialized();
      UiModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ConfigurationsViewmodelStateModel';

  static EnvironmentModel _$environment(ConfigurationsViewmodelStateModel v) =>
      v.environment;
  static const Field<ConfigurationsViewmodelStateModel, EnvironmentModel>
      _f$environment = Field('environment', _$environment);
  static CameraRotation _$cameraRotation(ConfigurationsViewmodelStateModel v) =>
      v.cameraRotation;
  static const Field<ConfigurationsViewmodelStateModel, CameraRotation>
      _f$cameraRotation = Field('cameraRotation', _$cameraRotation,
          key: 'camera_rotation', opt: true, def: CameraRotation.deg0);
  static String? _$usedPrinter(ConfigurationsViewmodelStateModel v) =>
      v.usedPrinter;
  static const Field<ConfigurationsViewmodelStateModel, String> _f$usedPrinter =
      Field('usedPrinter', _$usedPrinter, key: 'used_printer', opt: true);
  static UiModel _$ui(ConfigurationsViewmodelStateModel v) => v.ui;
  static const Field<ConfigurationsViewmodelStateModel, UiModel> _f$ui =
      Field('ui', _$ui);

  @override
  final MappableFields<ConfigurationsViewmodelStateModel> fields = const {
    #environment: _f$environment,
    #cameraRotation: _f$cameraRotation,
    #usedPrinter: _f$usedPrinter,
    #ui: _f$ui,
  };

  static ConfigurationsViewmodelStateModel _instantiate(DecodingData data) {
    return ConfigurationsViewmodelStateModel(
        environment: data.dec(_f$environment),
        cameraRotation: data.dec(_f$cameraRotation),
        usedPrinter: data.dec(_f$usedPrinter),
        ui: data.dec(_f$ui));
  }

  @override
  final Function instantiate = _instantiate;

  static ConfigurationsViewmodelStateModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized()
        .decodeMap<ConfigurationsViewmodelStateModel>(map);
  }

  static ConfigurationsViewmodelStateModel fromJson(String json) {
    return ensureInitialized()
        .decodeJson<ConfigurationsViewmodelStateModel>(json);
  }
}

mixin ConfigurationsViewmodelStateModelMappable {
  String toJson() {
    return ConfigurationsViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<ConfigurationsViewmodelStateModel>(
            this as ConfigurationsViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return ConfigurationsViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<ConfigurationsViewmodelStateModel>(
            this as ConfigurationsViewmodelStateModel);
  }

  ConfigurationsViewmodelStateModelCopyWith<ConfigurationsViewmodelStateModel,
          ConfigurationsViewmodelStateModel, ConfigurationsViewmodelStateModel>
      get copyWith => _ConfigurationsViewmodelStateModelCopyWithImpl(
          this as ConfigurationsViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return ConfigurationsViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as ConfigurationsViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return ConfigurationsViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as ConfigurationsViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return ConfigurationsViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as ConfigurationsViewmodelStateModel);
  }
}

extension ConfigurationsViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ConfigurationsViewmodelStateModel, $Out> {
  ConfigurationsViewmodelStateModelCopyWith<$R,
          ConfigurationsViewmodelStateModel, $Out>
      get $asConfigurationsViewmodelStateModel => $base.as((v, t, t2) =>
          _ConfigurationsViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class ConfigurationsViewmodelStateModelCopyWith<
    $R,
    $In extends ConfigurationsViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  EnvironmentModelCopyWith<$R, EnvironmentModel, EnvironmentModel>
      get environment;
  UiModelCopyWith<$R, UiModel, UiModel> get ui;
  $R call(
      {EnvironmentModel? environment,
      CameraRotation? cameraRotation,
      String? usedPrinter,
      UiModel? ui});
  ConfigurationsViewmodelStateModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _ConfigurationsViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ConfigurationsViewmodelStateModel, $Out>
    implements
        ConfigurationsViewmodelStateModelCopyWith<$R,
            ConfigurationsViewmodelStateModel, $Out> {
  _ConfigurationsViewmodelStateModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ConfigurationsViewmodelStateModel> $mapper =
      ConfigurationsViewmodelStateModelMapper.ensureInitialized();
  @override
  EnvironmentModelCopyWith<$R, EnvironmentModel, EnvironmentModel>
      get environment =>
          $value.environment.copyWith.$chain((v) => call(environment: v));
  @override
  UiModelCopyWith<$R, UiModel, UiModel> get ui =>
      $value.ui.copyWith.$chain((v) => call(ui: v));
  @override
  $R call(
          {EnvironmentModel? environment,
          CameraRotation? cameraRotation,
          Object? usedPrinter = $none,
          UiModel? ui}) =>
      $apply(FieldCopyWithData({
        if (environment != null) #environment: environment,
        if (cameraRotation != null) #cameraRotation: cameraRotation,
        if (usedPrinter != $none) #usedPrinter: usedPrinter,
        if (ui != null) #ui: ui
      }));
  @override
  ConfigurationsViewmodelStateModel $make(CopyWithData data) =>
      ConfigurationsViewmodelStateModel(
          environment: data.get(#environment, or: $value.environment),
          cameraRotation: data.get(#cameraRotation, or: $value.cameraRotation),
          usedPrinter: data.get(#usedPrinter, or: $value.usedPrinter),
          ui: data.get(#ui, or: $value.ui));

  @override
  ConfigurationsViewmodelStateModelCopyWith<$R2,
      ConfigurationsViewmodelStateModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _ConfigurationsViewmodelStateModelCopyWithImpl($value, $cast, t);
}

class UiModelMapper extends ClassMapperBase<UiModel> {
  UiModelMapper._();

  static UiModelMapper? _instance;
  static UiModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = UiModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'UiModel';

  static int _$activeTabIndex(UiModel v) => v.activeTabIndex;
  static const Field<UiModel, int> _f$activeTabIndex =
      Field('activeTabIndex', _$activeTabIndex, key: 'active_tab_index');

  @override
  final MappableFields<UiModel> fields = const {
    #activeTabIndex: _f$activeTabIndex,
  };

  static UiModel _instantiate(DecodingData data) {
    return UiModel(activeTabIndex: data.dec(_f$activeTabIndex));
  }

  @override
  final Function instantiate = _instantiate;

  static UiModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<UiModel>(map);
  }

  static UiModel fromJson(String json) {
    return ensureInitialized().decodeJson<UiModel>(json);
  }
}

mixin UiModelMappable {
  String toJson() {
    return UiModelMapper.ensureInitialized()
        .encodeJson<UiModel>(this as UiModel);
  }

  Map<String, dynamic> toMap() {
    return UiModelMapper.ensureInitialized()
        .encodeMap<UiModel>(this as UiModel);
  }

  UiModelCopyWith<UiModel, UiModel, UiModel> get copyWith =>
      _UiModelCopyWithImpl(this as UiModel, $identity, $identity);
  @override
  String toString() {
    return UiModelMapper.ensureInitialized().stringifyValue(this as UiModel);
  }

  @override
  bool operator ==(Object other) {
    return UiModelMapper.ensureInitialized()
        .equalsValue(this as UiModel, other);
  }

  @override
  int get hashCode {
    return UiModelMapper.ensureInitialized().hashValue(this as UiModel);
  }
}

extension UiModelValueCopy<$R, $Out> on ObjectCopyWith<$R, UiModel, $Out> {
  UiModelCopyWith<$R, UiModel, $Out> get $asUiModel =>
      $base.as((v, t, t2) => _UiModelCopyWithImpl(v, t, t2));
}

abstract class UiModelCopyWith<$R, $In extends UiModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? activeTabIndex});
  UiModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _UiModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, UiModel, $Out>
    implements UiModelCopyWith<$R, UiModel, $Out> {
  _UiModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<UiModel> $mapper =
      UiModelMapper.ensureInitialized();
  @override
  $R call({int? activeTabIndex}) => $apply(FieldCopyWithData(
      {if (activeTabIndex != null) #activeTabIndex: activeTabIndex}));
  @override
  UiModel $make(CopyWithData data) => UiModel(
      activeTabIndex: data.get(#activeTabIndex, or: $value.activeTabIndex));

  @override
  UiModelCopyWith<$R2, UiModel, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _UiModelCopyWithImpl($value, $cast, t);
}
