// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'service_page_model.dart';

class ServicePageModelMapper extends ClassMapperBase<ServicePageModel> {
  ServicePageModelMapper._();

  static ServicePageModelMapper? _instance;
  static ServicePageModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ServicePageModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ServicePageModel';

  static bool _$autoPrint(ServicePageModel v) => v.autoPrint;
  static const Field<ServicePageModel, bool> _f$autoPrint =
      Field('autoPrint', _$autoPrint, key: 'auto_print');
  static bool _$backgroundPageActive(ServicePageModel v) =>
      v.backgroundPageActive;
  static const Field<ServicePageModel, bool> _f$backgroundPageActive = Field(
      'backgroundPageActive', _$backgroundPageActive,
      key: 'background_page_active');
  static bool _$directEdit(ServicePageModel v) => v.directEdit;
  static const Field<ServicePageModel, bool> _f$directEdit =
      Field('directEdit', _$directEdit, key: 'direct_edit');
  static bool _$directOrder(ServicePageModel v) => v.directOrder;
  static const Field<ServicePageModel, bool> _f$directOrder =
      Field('directOrder', _$directOrder, key: 'direct_order');
  static bool _$filterPageActive(ServicePageModel v) => v.filterPageActive;
  static const Field<ServicePageModel, bool> _f$filterPageActive =
      Field('filterPageActive', _$filterPageActive, key: 'filter_page_active');
  static String _$id(ServicePageModel v) => v.id;
  static const Field<ServicePageModel, String> _f$id = Field('id', _$id);
  static bool _$layoutPageActive(ServicePageModel v) => v.layoutPageActive;
  static const Field<ServicePageModel, bool> _f$layoutPageActive =
      Field('layoutPageActive', _$layoutPageActive, key: 'layout_page_active');
  static String _$serviceTypeName(ServicePageModel v) => v.serviceTypeName;
  static const Field<ServicePageModel, String> _f$serviceTypeName =
      Field('serviceTypeName', _$serviceTypeName, key: 'service_type_name');
  static bool _$stickerPageActive(ServicePageModel v) => v.stickerPageActive;
  static const Field<ServicePageModel, bool> _f$stickerPageActive = Field(
      'stickerPageActive', _$stickerPageActive,
      key: 'sticker_page_active');

  @override
  final MappableFields<ServicePageModel> fields = const {
    #autoPrint: _f$autoPrint,
    #backgroundPageActive: _f$backgroundPageActive,
    #directEdit: _f$directEdit,
    #directOrder: _f$directOrder,
    #filterPageActive: _f$filterPageActive,
    #id: _f$id,
    #layoutPageActive: _f$layoutPageActive,
    #serviceTypeName: _f$serviceTypeName,
    #stickerPageActive: _f$stickerPageActive,
  };

  static ServicePageModel _instantiate(DecodingData data) {
    return ServicePageModel(
        autoPrint: data.dec(_f$autoPrint),
        backgroundPageActive: data.dec(_f$backgroundPageActive),
        directEdit: data.dec(_f$directEdit),
        directOrder: data.dec(_f$directOrder),
        filterPageActive: data.dec(_f$filterPageActive),
        id: data.dec(_f$id),
        layoutPageActive: data.dec(_f$layoutPageActive),
        serviceTypeName: data.dec(_f$serviceTypeName),
        stickerPageActive: data.dec(_f$stickerPageActive));
  }

  @override
  final Function instantiate = _instantiate;

  static ServicePageModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ServicePageModel>(map);
  }

  static ServicePageModel fromJson(String json) {
    return ensureInitialized().decodeJson<ServicePageModel>(json);
  }
}

mixin ServicePageModelMappable {
  String toJson() {
    return ServicePageModelMapper.ensureInitialized()
        .encodeJson<ServicePageModel>(this as ServicePageModel);
  }

  Map<String, dynamic> toMap() {
    return ServicePageModelMapper.ensureInitialized()
        .encodeMap<ServicePageModel>(this as ServicePageModel);
  }

  ServicePageModelCopyWith<ServicePageModel, ServicePageModel, ServicePageModel>
      get copyWith => _ServicePageModelCopyWithImpl(
          this as ServicePageModel, $identity, $identity);
  @override
  String toString() {
    return ServicePageModelMapper.ensureInitialized()
        .stringifyValue(this as ServicePageModel);
  }

  @override
  bool operator ==(Object other) {
    return ServicePageModelMapper.ensureInitialized()
        .equalsValue(this as ServicePageModel, other);
  }

  @override
  int get hashCode {
    return ServicePageModelMapper.ensureInitialized()
        .hashValue(this as ServicePageModel);
  }
}

extension ServicePageModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ServicePageModel, $Out> {
  ServicePageModelCopyWith<$R, ServicePageModel, $Out>
      get $asServicePageModel =>
          $base.as((v, t, t2) => _ServicePageModelCopyWithImpl(v, t, t2));
}

abstract class ServicePageModelCopyWith<$R, $In extends ServicePageModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {bool? autoPrint,
      bool? backgroundPageActive,
      bool? directEdit,
      bool? directOrder,
      bool? filterPageActive,
      String? id,
      bool? layoutPageActive,
      String? serviceTypeName,
      bool? stickerPageActive});
  ServicePageModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _ServicePageModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ServicePageModel, $Out>
    implements ServicePageModelCopyWith<$R, ServicePageModel, $Out> {
  _ServicePageModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ServicePageModel> $mapper =
      ServicePageModelMapper.ensureInitialized();
  @override
  $R call(
          {bool? autoPrint,
          bool? backgroundPageActive,
          bool? directEdit,
          bool? directOrder,
          bool? filterPageActive,
          String? id,
          bool? layoutPageActive,
          String? serviceTypeName,
          bool? stickerPageActive}) =>
      $apply(FieldCopyWithData({
        if (autoPrint != null) #autoPrint: autoPrint,
        if (backgroundPageActive != null)
          #backgroundPageActive: backgroundPageActive,
        if (directEdit != null) #directEdit: directEdit,
        if (directOrder != null) #directOrder: directOrder,
        if (filterPageActive != null) #filterPageActive: filterPageActive,
        if (id != null) #id: id,
        if (layoutPageActive != null) #layoutPageActive: layoutPageActive,
        if (serviceTypeName != null) #serviceTypeName: serviceTypeName,
        if (stickerPageActive != null) #stickerPageActive: stickerPageActive
      }));
  @override
  ServicePageModel $make(CopyWithData data) => ServicePageModel(
      autoPrint: data.get(#autoPrint, or: $value.autoPrint),
      backgroundPageActive:
          data.get(#backgroundPageActive, or: $value.backgroundPageActive),
      directEdit: data.get(#directEdit, or: $value.directEdit),
      directOrder: data.get(#directOrder, or: $value.directOrder),
      filterPageActive:
          data.get(#filterPageActive, or: $value.filterPageActive),
      id: data.get(#id, or: $value.id),
      layoutPageActive:
          data.get(#layoutPageActive, or: $value.layoutPageActive),
      serviceTypeName: data.get(#serviceTypeName, or: $value.serviceTypeName),
      stickerPageActive:
          data.get(#stickerPageActive, or: $value.stickerPageActive));

  @override
  ServicePageModelCopyWith<$R2, ServicePageModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _ServicePageModelCopyWithImpl($value, $cast, t);
}
