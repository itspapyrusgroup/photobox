// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'package_model.dart';

class PackageModelMapper extends ClassMapperBase<PackageModel> {
  PackageModelMapper._();

  static PackageModelMapper? _instance;
  static PackageModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PackageModelMapper._());
      AddonModelMapper.ensureInitialized();
      PromotionModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PackageModel';

  static List<AddonModel> _$addOns(PackageModel v) => v.addOns;
  static const Field<PackageModel, List<AddonModel>> _f$addOns =
      Field('addOns', _$addOns, key: 'add_ons');
  static String _$description(PackageModel v) => v.description;
  static const Field<PackageModel, String> _f$description =
      Field('description', _$description);
  static String? _$image(PackageModel v) => v.image;
  static const Field<PackageModel, String> _f$image =
      Field('image', _$image, opt: true);
  static bool? _$isDiscounted(PackageModel v) => v.isDiscounted;
  static const Field<PackageModel, bool> _f$isDiscounted =
      Field('isDiscounted', _$isDiscounted, key: 'is_discounted', opt: true);
  static int _$packageId(PackageModel v) => v.packageId;
  static const Field<PackageModel, int> _f$packageId =
      Field('packageId', _$packageId, key: 'package_id');
  static String _$packageName(PackageModel v) => v.packageName;
  static const Field<PackageModel, String> _f$packageName =
      Field('packageName', _$packageName, key: 'package_name');
  static int _$price(PackageModel v) => v.price;
  static const Field<PackageModel, int> _f$price = Field('price', _$price);
  static PromotionModel? _$promotion(PackageModel v) => v.promotion;
  static const Field<PackageModel, PromotionModel> _f$promotion =
      Field('promotion', _$promotion, opt: true);

  @override
  final MappableFields<PackageModel> fields = const {
    #addOns: _f$addOns,
    #description: _f$description,
    #image: _f$image,
    #isDiscounted: _f$isDiscounted,
    #packageId: _f$packageId,
    #packageName: _f$packageName,
    #price: _f$price,
    #promotion: _f$promotion,
  };

  static PackageModel _instantiate(DecodingData data) {
    return PackageModel(
        addOns: data.dec(_f$addOns),
        description: data.dec(_f$description),
        image: data.dec(_f$image),
        isDiscounted: data.dec(_f$isDiscounted),
        packageId: data.dec(_f$packageId),
        packageName: data.dec(_f$packageName),
        price: data.dec(_f$price),
        promotion: data.dec(_f$promotion));
  }

  @override
  final Function instantiate = _instantiate;

  static PackageModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PackageModel>(map);
  }

  static PackageModel fromJson(String json) {
    return ensureInitialized().decodeJson<PackageModel>(json);
  }
}

mixin PackageModelMappable {
  String toJson() {
    return PackageModelMapper.ensureInitialized()
        .encodeJson<PackageModel>(this as PackageModel);
  }

  Map<String, dynamic> toMap() {
    return PackageModelMapper.ensureInitialized()
        .encodeMap<PackageModel>(this as PackageModel);
  }

  PackageModelCopyWith<PackageModel, PackageModel, PackageModel> get copyWith =>
      _PackageModelCopyWithImpl(this as PackageModel, $identity, $identity);
  @override
  String toString() {
    return PackageModelMapper.ensureInitialized()
        .stringifyValue(this as PackageModel);
  }

  @override
  bool operator ==(Object other) {
    return PackageModelMapper.ensureInitialized()
        .equalsValue(this as PackageModel, other);
  }

  @override
  int get hashCode {
    return PackageModelMapper.ensureInitialized()
        .hashValue(this as PackageModel);
  }
}

extension PackageModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PackageModel, $Out> {
  PackageModelCopyWith<$R, PackageModel, $Out> get $asPackageModel =>
      $base.as((v, t, t2) => _PackageModelCopyWithImpl(v, t, t2));
}

abstract class PackageModelCopyWith<$R, $In extends PackageModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, AddonModel, AddonModelCopyWith<$R, AddonModel, AddonModel>>
      get addOns;
  PromotionModelCopyWith<$R, PromotionModel, PromotionModel>? get promotion;
  $R call(
      {List<AddonModel>? addOns,
      String? description,
      String? image,
      bool? isDiscounted,
      int? packageId,
      String? packageName,
      int? price,
      PromotionModel? promotion});
  PackageModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _PackageModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PackageModel, $Out>
    implements PackageModelCopyWith<$R, PackageModel, $Out> {
  _PackageModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PackageModel> $mapper =
      PackageModelMapper.ensureInitialized();
  @override
  ListCopyWith<$R, AddonModel, AddonModelCopyWith<$R, AddonModel, AddonModel>>
      get addOns => ListCopyWith($value.addOns, (v, t) => v.copyWith.$chain(t),
          (v) => call(addOns: v));
  @override
  PromotionModelCopyWith<$R, PromotionModel, PromotionModel>? get promotion =>
      $value.promotion?.copyWith.$chain((v) => call(promotion: v));
  @override
  $R call(
          {List<AddonModel>? addOns,
          String? description,
          Object? image = $none,
          Object? isDiscounted = $none,
          int? packageId,
          String? packageName,
          int? price,
          Object? promotion = $none}) =>
      $apply(FieldCopyWithData({
        if (addOns != null) #addOns: addOns,
        if (description != null) #description: description,
        if (image != $none) #image: image,
        if (isDiscounted != $none) #isDiscounted: isDiscounted,
        if (packageId != null) #packageId: packageId,
        if (packageName != null) #packageName: packageName,
        if (price != null) #price: price,
        if (promotion != $none) #promotion: promotion
      }));
  @override
  PackageModel $make(CopyWithData data) => PackageModel(
      addOns: data.get(#addOns, or: $value.addOns),
      description: data.get(#description, or: $value.description),
      image: data.get(#image, or: $value.image),
      isDiscounted: data.get(#isDiscounted, or: $value.isDiscounted),
      packageId: data.get(#packageId, or: $value.packageId),
      packageName: data.get(#packageName, or: $value.packageName),
      price: data.get(#price, or: $value.price),
      promotion: data.get(#promotion, or: $value.promotion));

  @override
  PackageModelCopyWith<$R2, PackageModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PackageModelCopyWithImpl($value, $cast, t);
}
