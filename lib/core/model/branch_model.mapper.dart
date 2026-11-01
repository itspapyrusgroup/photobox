// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'branch_model.dart';

class BranchModelMapper extends ClassMapperBase<BranchModel> {
  BranchModelMapper._();

  static BranchModelMapper? _instance;
  static BranchModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = BranchModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'BranchModel';

  static int _$branchCode(BranchModel v) => v.branchCode;
  static const Field<BranchModel, int> _f$branchCode =
      Field('branchCode', _$branchCode, key: 'branch_code');
  static int _$branchId(BranchModel v) => v.branchId;
  static const Field<BranchModel, int> _f$branchId =
      Field('branchId', _$branchId, key: 'branch_id');
  static String _$branchName(BranchModel v) => v.branchName;
  static const Field<BranchModel, String> _f$branchName =
      Field('branchName', _$branchName, key: 'branch_name');
  static String? _$image(BranchModel v) => v.image;
  static const Field<BranchModel, String> _f$image =
      Field('image', _$image, opt: true);
  static String _$notificationMethods(BranchModel v) => v.notificationMethods;
  static const Field<BranchModel, String> _f$notificationMethods = Field(
      'notificationMethods', _$notificationMethods,
      key: 'notification_methods');

  @override
  final MappableFields<BranchModel> fields = const {
    #branchCode: _f$branchCode,
    #branchId: _f$branchId,
    #branchName: _f$branchName,
    #image: _f$image,
    #notificationMethods: _f$notificationMethods,
  };

  static BranchModel _instantiate(DecodingData data) {
    return BranchModel(
        branchCode: data.dec(_f$branchCode),
        branchId: data.dec(_f$branchId),
        branchName: data.dec(_f$branchName),
        image: data.dec(_f$image),
        notificationMethods: data.dec(_f$notificationMethods));
  }

  @override
  final Function instantiate = _instantiate;

  static BranchModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<BranchModel>(map);
  }

  static BranchModel fromJson(String json) {
    return ensureInitialized().decodeJson<BranchModel>(json);
  }
}

mixin BranchModelMappable {
  String toJson() {
    return BranchModelMapper.ensureInitialized()
        .encodeJson<BranchModel>(this as BranchModel);
  }

  Map<String, dynamic> toMap() {
    return BranchModelMapper.ensureInitialized()
        .encodeMap<BranchModel>(this as BranchModel);
  }

  BranchModelCopyWith<BranchModel, BranchModel, BranchModel> get copyWith =>
      _BranchModelCopyWithImpl(this as BranchModel, $identity, $identity);
  @override
  String toString() {
    return BranchModelMapper.ensureInitialized()
        .stringifyValue(this as BranchModel);
  }

  @override
  bool operator ==(Object other) {
    return BranchModelMapper.ensureInitialized()
        .equalsValue(this as BranchModel, other);
  }

  @override
  int get hashCode {
    return BranchModelMapper.ensureInitialized().hashValue(this as BranchModel);
  }
}

extension BranchModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, BranchModel, $Out> {
  BranchModelCopyWith<$R, BranchModel, $Out> get $asBranchModel =>
      $base.as((v, t, t2) => _BranchModelCopyWithImpl(v, t, t2));
}

abstract class BranchModelCopyWith<$R, $In extends BranchModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? branchCode,
      int? branchId,
      String? branchName,
      String? image,
      String? notificationMethods});
  BranchModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _BranchModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, BranchModel, $Out>
    implements BranchModelCopyWith<$R, BranchModel, $Out> {
  _BranchModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<BranchModel> $mapper =
      BranchModelMapper.ensureInitialized();
  @override
  $R call(
          {int? branchCode,
          int? branchId,
          String? branchName,
          Object? image = $none,
          String? notificationMethods}) =>
      $apply(FieldCopyWithData({
        if (branchCode != null) #branchCode: branchCode,
        if (branchId != null) #branchId: branchId,
        if (branchName != null) #branchName: branchName,
        if (image != $none) #image: image,
        if (notificationMethods != null)
          #notificationMethods: notificationMethods
      }));
  @override
  BranchModel $make(CopyWithData data) => BranchModel(
      branchCode: data.get(#branchCode, or: $value.branchCode),
      branchId: data.get(#branchId, or: $value.branchId),
      branchName: data.get(#branchName, or: $value.branchName),
      image: data.get(#image, or: $value.image),
      notificationMethods:
          data.get(#notificationMethods, or: $value.notificationMethods));

  @override
  BranchModelCopyWith<$R2, BranchModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _BranchModelCopyWithImpl($value, $cast, t);
}
