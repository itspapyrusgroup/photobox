// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'editing_page_model.dart';

class EditingPageModelMapper extends ClassMapperBase<EditingPageModel> {
  EditingPageModelMapper._();

  static EditingPageModelMapper? _instance;
  static EditingPageModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = EditingPageModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'EditingPageModel';

  static String _$pageName(EditingPageModel v) => v.pageName;
  static const Field<EditingPageModel, String> _f$pageName =
      Field('pageName', _$pageName, key: 'page_name');
  static String _$path(EditingPageModel v) => v.path;
  static const Field<EditingPageModel, String> _f$path = Field('path', _$path);
  static bool _$enabled(EditingPageModel v) => v.enabled;
  static const Field<EditingPageModel, bool> _f$enabled =
      Field('enabled', _$enabled);

  @override
  final MappableFields<EditingPageModel> fields = const {
    #pageName: _f$pageName,
    #path: _f$path,
    #enabled: _f$enabled,
  };

  static EditingPageModel _instantiate(DecodingData data) {
    return EditingPageModel(
        pageName: data.dec(_f$pageName),
        path: data.dec(_f$path),
        enabled: data.dec(_f$enabled));
  }

  @override
  final Function instantiate = _instantiate;

  static EditingPageModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<EditingPageModel>(map);
  }

  static EditingPageModel fromJson(String json) {
    return ensureInitialized().decodeJson<EditingPageModel>(json);
  }
}

mixin EditingPageModelMappable {
  String toJson() {
    return EditingPageModelMapper.ensureInitialized()
        .encodeJson<EditingPageModel>(this as EditingPageModel);
  }

  Map<String, dynamic> toMap() {
    return EditingPageModelMapper.ensureInitialized()
        .encodeMap<EditingPageModel>(this as EditingPageModel);
  }

  EditingPageModelCopyWith<EditingPageModel, EditingPageModel, EditingPageModel>
      get copyWith => _EditingPageModelCopyWithImpl(
          this as EditingPageModel, $identity, $identity);
  @override
  String toString() {
    return EditingPageModelMapper.ensureInitialized()
        .stringifyValue(this as EditingPageModel);
  }

  @override
  bool operator ==(Object other) {
    return EditingPageModelMapper.ensureInitialized()
        .equalsValue(this as EditingPageModel, other);
  }

  @override
  int get hashCode {
    return EditingPageModelMapper.ensureInitialized()
        .hashValue(this as EditingPageModel);
  }
}

extension EditingPageModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, EditingPageModel, $Out> {
  EditingPageModelCopyWith<$R, EditingPageModel, $Out>
      get $asEditingPageModel =>
          $base.as((v, t, t2) => _EditingPageModelCopyWithImpl(v, t, t2));
}

abstract class EditingPageModelCopyWith<$R, $In extends EditingPageModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? pageName, String? path, bool? enabled});
  EditingPageModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _EditingPageModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, EditingPageModel, $Out>
    implements EditingPageModelCopyWith<$R, EditingPageModel, $Out> {
  _EditingPageModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<EditingPageModel> $mapper =
      EditingPageModelMapper.ensureInitialized();
  @override
  $R call({String? pageName, String? path, bool? enabled}) =>
      $apply(FieldCopyWithData({
        if (pageName != null) #pageName: pageName,
        if (path != null) #path: path,
        if (enabled != null) #enabled: enabled
      }));
  @override
  EditingPageModel $make(CopyWithData data) => EditingPageModel(
      pageName: data.get(#pageName, or: $value.pageName),
      path: data.get(#path, or: $value.path),
      enabled: data.get(#enabled, or: $value.enabled));

  @override
  EditingPageModelCopyWith<$R2, EditingPageModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _EditingPageModelCopyWithImpl($value, $cast, t);
}
