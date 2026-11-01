// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'filter_category_model.dart';

class FilterCategoryModelMapper extends ClassMapperBase<FilterCategoryModel> {
  FilterCategoryModelMapper._();

  static FilterCategoryModelMapper? _instance;
  static FilterCategoryModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = FilterCategoryModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'FilterCategoryModel';

  static int _$filterCategoryId(FilterCategoryModel v) => v.filterCategoryId;
  static const Field<FilterCategoryModel, int> _f$filterCategoryId =
      Field('filterCategoryId', _$filterCategoryId, key: 'filter_category_id');
  static String _$name(FilterCategoryModel v) => v.name;
  static const Field<FilterCategoryModel, String> _f$name =
      Field('name', _$name);

  @override
  final MappableFields<FilterCategoryModel> fields = const {
    #filterCategoryId: _f$filterCategoryId,
    #name: _f$name,
  };

  static FilterCategoryModel _instantiate(DecodingData data) {
    return FilterCategoryModel(
        filterCategoryId: data.dec(_f$filterCategoryId),
        name: data.dec(_f$name));
  }

  @override
  final Function instantiate = _instantiate;

  static FilterCategoryModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<FilterCategoryModel>(map);
  }

  static FilterCategoryModel fromJson(String json) {
    return ensureInitialized().decodeJson<FilterCategoryModel>(json);
  }
}

mixin FilterCategoryModelMappable {
  String toJson() {
    return FilterCategoryModelMapper.ensureInitialized()
        .encodeJson<FilterCategoryModel>(this as FilterCategoryModel);
  }

  Map<String, dynamic> toMap() {
    return FilterCategoryModelMapper.ensureInitialized()
        .encodeMap<FilterCategoryModel>(this as FilterCategoryModel);
  }

  FilterCategoryModelCopyWith<FilterCategoryModel, FilterCategoryModel,
          FilterCategoryModel>
      get copyWith => _FilterCategoryModelCopyWithImpl(
          this as FilterCategoryModel, $identity, $identity);
  @override
  String toString() {
    return FilterCategoryModelMapper.ensureInitialized()
        .stringifyValue(this as FilterCategoryModel);
  }

  @override
  bool operator ==(Object other) {
    return FilterCategoryModelMapper.ensureInitialized()
        .equalsValue(this as FilterCategoryModel, other);
  }

  @override
  int get hashCode {
    return FilterCategoryModelMapper.ensureInitialized()
        .hashValue(this as FilterCategoryModel);
  }
}

extension FilterCategoryModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, FilterCategoryModel, $Out> {
  FilterCategoryModelCopyWith<$R, FilterCategoryModel, $Out>
      get $asFilterCategoryModel =>
          $base.as((v, t, t2) => _FilterCategoryModelCopyWithImpl(v, t, t2));
}

abstract class FilterCategoryModelCopyWith<$R, $In extends FilterCategoryModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? filterCategoryId, String? name});
  FilterCategoryModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _FilterCategoryModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, FilterCategoryModel, $Out>
    implements FilterCategoryModelCopyWith<$R, FilterCategoryModel, $Out> {
  _FilterCategoryModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<FilterCategoryModel> $mapper =
      FilterCategoryModelMapper.ensureInitialized();
  @override
  $R call({int? filterCategoryId, String? name}) => $apply(FieldCopyWithData({
        if (filterCategoryId != null) #filterCategoryId: filterCategoryId,
        if (name != null) #name: name
      }));
  @override
  FilterCategoryModel $make(CopyWithData data) => FilterCategoryModel(
      filterCategoryId:
          data.get(#filterCategoryId, or: $value.filterCategoryId),
      name: data.get(#name, or: $value.name));

  @override
  FilterCategoryModelCopyWith<$R2, FilterCategoryModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _FilterCategoryModelCopyWithImpl($value, $cast, t);
}
