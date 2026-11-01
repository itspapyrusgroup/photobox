// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'filter_model.dart';

class FilterModelMapper extends ClassMapperBase<FilterModel> {
  FilterModelMapper._();

  static FilterModelMapper? _instance;
  static FilterModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = FilterModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'FilterModel';

  static int _$filterId(FilterModel v) => v.filterId;
  static const Field<FilterModel, int> _f$filterId =
      Field('filterId', _$filterId, key: 'filter_id');
  static String _$name(FilterModel v) => v.name;
  static const Field<FilterModel, String> _f$name = Field('name', _$name);
  static String _$fileUrl(FilterModel v) => v.fileUrl;
  static const Field<FilterModel, String> _f$fileUrl =
      Field('fileUrl', _$fileUrl, key: 'file_url');
  static String? _$filterPreview(FilterModel v) => v.filterPreview;
  static const Field<FilterModel, String> _f$filterPreview =
      Field('filterPreview', _$filterPreview, key: 'filter_preview', opt: true);
  static int _$categoryId(FilterModel v) => v.categoryId;
  static const Field<FilterModel, int> _f$categoryId =
      Field('categoryId', _$categoryId, key: 'category_id');

  @override
  final MappableFields<FilterModel> fields = const {
    #filterId: _f$filterId,
    #name: _f$name,
    #fileUrl: _f$fileUrl,
    #filterPreview: _f$filterPreview,
    #categoryId: _f$categoryId,
  };

  static FilterModel _instantiate(DecodingData data) {
    return FilterModel(
        filterId: data.dec(_f$filterId),
        name: data.dec(_f$name),
        fileUrl: data.dec(_f$fileUrl),
        filterPreview: data.dec(_f$filterPreview),
        categoryId: data.dec(_f$categoryId));
  }

  @override
  final Function instantiate = _instantiate;

  static FilterModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<FilterModel>(map);
  }

  static FilterModel fromJson(String json) {
    return ensureInitialized().decodeJson<FilterModel>(json);
  }
}

mixin FilterModelMappable {
  String toJson() {
    return FilterModelMapper.ensureInitialized()
        .encodeJson<FilterModel>(this as FilterModel);
  }

  Map<String, dynamic> toMap() {
    return FilterModelMapper.ensureInitialized()
        .encodeMap<FilterModel>(this as FilterModel);
  }

  FilterModelCopyWith<FilterModel, FilterModel, FilterModel> get copyWith =>
      _FilterModelCopyWithImpl(this as FilterModel, $identity, $identity);
  @override
  String toString() {
    return FilterModelMapper.ensureInitialized()
        .stringifyValue(this as FilterModel);
  }

  @override
  bool operator ==(Object other) {
    return FilterModelMapper.ensureInitialized()
        .equalsValue(this as FilterModel, other);
  }

  @override
  int get hashCode {
    return FilterModelMapper.ensureInitialized().hashValue(this as FilterModel);
  }
}

extension FilterModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, FilterModel, $Out> {
  FilterModelCopyWith<$R, FilterModel, $Out> get $asFilterModel =>
      $base.as((v, t, t2) => _FilterModelCopyWithImpl(v, t, t2));
}

abstract class FilterModelCopyWith<$R, $In extends FilterModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? filterId,
      String? name,
      String? fileUrl,
      String? filterPreview,
      int? categoryId});
  FilterModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _FilterModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, FilterModel, $Out>
    implements FilterModelCopyWith<$R, FilterModel, $Out> {
  _FilterModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<FilterModel> $mapper =
      FilterModelMapper.ensureInitialized();
  @override
  $R call(
          {int? filterId,
          String? name,
          String? fileUrl,
          Object? filterPreview = $none,
          int? categoryId}) =>
      $apply(FieldCopyWithData({
        if (filterId != null) #filterId: filterId,
        if (name != null) #name: name,
        if (fileUrl != null) #fileUrl: fileUrl,
        if (filterPreview != $none) #filterPreview: filterPreview,
        if (categoryId != null) #categoryId: categoryId
      }));
  @override
  FilterModel $make(CopyWithData data) => FilterModel(
      filterId: data.get(#filterId, or: $value.filterId),
      name: data.get(#name, or: $value.name),
      fileUrl: data.get(#fileUrl, or: $value.fileUrl),
      filterPreview: data.get(#filterPreview, or: $value.filterPreview),
      categoryId: data.get(#categoryId, or: $value.categoryId));

  @override
  FilterModelCopyWith<$R2, FilterModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _FilterModelCopyWithImpl($value, $cast, t);
}
