// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'service_package_model.dart';

class ServicePackageModelMapper extends ClassMapperBase<ServicePackageModel> {
  ServicePackageModelMapper._();

  static ServicePackageModelMapper? _instance;
  static ServicePackageModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ServicePackageModelMapper._());
      PackageModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ServicePackageModel';

  static int _$serviceId(ServicePackageModel v) => v.serviceId;
  static const Field<ServicePackageModel, int> _f$serviceId =
      Field('serviceId', _$serviceId, key: 'service_id');
  static String _$serviceName(ServicePackageModel v) => v.serviceName;
  static const Field<ServicePackageModel, String> _f$serviceName =
      Field('serviceName', _$serviceName, key: 'service_name');
  static List<PackageModel> _$packages(ServicePackageModel v) => v.packages;
  static const Field<ServicePackageModel, List<PackageModel>> _f$packages =
      Field('packages', _$packages);

  @override
  final MappableFields<ServicePackageModel> fields = const {
    #serviceId: _f$serviceId,
    #serviceName: _f$serviceName,
    #packages: _f$packages,
  };

  static ServicePackageModel _instantiate(DecodingData data) {
    return ServicePackageModel(
        serviceId: data.dec(_f$serviceId),
        serviceName: data.dec(_f$serviceName),
        packages: data.dec(_f$packages));
  }

  @override
  final Function instantiate = _instantiate;

  static ServicePackageModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ServicePackageModel>(map);
  }

  static ServicePackageModel fromJson(String json) {
    return ensureInitialized().decodeJson<ServicePackageModel>(json);
  }
}

mixin ServicePackageModelMappable {
  String toJson() {
    return ServicePackageModelMapper.ensureInitialized()
        .encodeJson<ServicePackageModel>(this as ServicePackageModel);
  }

  Map<String, dynamic> toMap() {
    return ServicePackageModelMapper.ensureInitialized()
        .encodeMap<ServicePackageModel>(this as ServicePackageModel);
  }

  ServicePackageModelCopyWith<ServicePackageModel, ServicePackageModel,
          ServicePackageModel>
      get copyWith => _ServicePackageModelCopyWithImpl(
          this as ServicePackageModel, $identity, $identity);
  @override
  String toString() {
    return ServicePackageModelMapper.ensureInitialized()
        .stringifyValue(this as ServicePackageModel);
  }

  @override
  bool operator ==(Object other) {
    return ServicePackageModelMapper.ensureInitialized()
        .equalsValue(this as ServicePackageModel, other);
  }

  @override
  int get hashCode {
    return ServicePackageModelMapper.ensureInitialized()
        .hashValue(this as ServicePackageModel);
  }
}

extension ServicePackageModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ServicePackageModel, $Out> {
  ServicePackageModelCopyWith<$R, ServicePackageModel, $Out>
      get $asServicePackageModel =>
          $base.as((v, t, t2) => _ServicePackageModelCopyWithImpl(v, t, t2));
}

abstract class ServicePackageModelCopyWith<$R, $In extends ServicePackageModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, PackageModel,
      PackageModelCopyWith<$R, PackageModel, PackageModel>> get packages;
  $R call({int? serviceId, String? serviceName, List<PackageModel>? packages});
  ServicePackageModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _ServicePackageModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ServicePackageModel, $Out>
    implements ServicePackageModelCopyWith<$R, ServicePackageModel, $Out> {
  _ServicePackageModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ServicePackageModel> $mapper =
      ServicePackageModelMapper.ensureInitialized();
  @override
  ListCopyWith<$R, PackageModel,
          PackageModelCopyWith<$R, PackageModel, PackageModel>>
      get packages => ListCopyWith($value.packages,
          (v, t) => v.copyWith.$chain(t), (v) => call(packages: v));
  @override
  $R call(
          {int? serviceId,
          String? serviceName,
          List<PackageModel>? packages}) =>
      $apply(FieldCopyWithData({
        if (serviceId != null) #serviceId: serviceId,
        if (serviceName != null) #serviceName: serviceName,
        if (packages != null) #packages: packages
      }));
  @override
  ServicePackageModel $make(CopyWithData data) => ServicePackageModel(
      serviceId: data.get(#serviceId, or: $value.serviceId),
      serviceName: data.get(#serviceName, or: $value.serviceName),
      packages: data.get(#packages, or: $value.packages));

  @override
  ServicePackageModelCopyWith<$R2, ServicePackageModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _ServicePackageModelCopyWithImpl($value, $cast, t);
}
