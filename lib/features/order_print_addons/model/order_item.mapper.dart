// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_item.dart';

class OrderItemMapper extends ClassMapperBase<OrderItem> {
  OrderItemMapper._();

  static OrderItemMapper? _instance;
  static OrderItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OrderItemMapper._());
      PackageAddonModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'OrderItem';

  static String _$id(OrderItem v) => v.id;
  static const Field<OrderItem, String> _f$id = Field('id', _$id);
  static PackageAddonModel _$addon(OrderItem v) => v.addon;
  static const Field<OrderItem, PackageAddonModel> _f$addon =
      Field('addon', _$addon);
  static int _$quantity(OrderItem v) => v.quantity;
  static const Field<OrderItem, int> _f$quantity =
      Field('quantity', _$quantity);

  @override
  final MappableFields<OrderItem> fields = const {
    #id: _f$id,
    #addon: _f$addon,
    #quantity: _f$quantity,
  };

  static OrderItem _instantiate(DecodingData data) {
    return OrderItem(
        id: data.dec(_f$id),
        addon: data.dec(_f$addon),
        quantity: data.dec(_f$quantity));
  }

  @override
  final Function instantiate = _instantiate;

  static OrderItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OrderItem>(map);
  }

  static OrderItem fromJson(String json) {
    return ensureInitialized().decodeJson<OrderItem>(json);
  }
}

mixin OrderItemMappable {
  String toJson() {
    return OrderItemMapper.ensureInitialized()
        .encodeJson<OrderItem>(this as OrderItem);
  }

  Map<String, dynamic> toMap() {
    return OrderItemMapper.ensureInitialized()
        .encodeMap<OrderItem>(this as OrderItem);
  }

  OrderItemCopyWith<OrderItem, OrderItem, OrderItem> get copyWith =>
      _OrderItemCopyWithImpl(this as OrderItem, $identity, $identity);
  @override
  String toString() {
    return OrderItemMapper.ensureInitialized()
        .stringifyValue(this as OrderItem);
  }

  @override
  bool operator ==(Object other) {
    return OrderItemMapper.ensureInitialized()
        .equalsValue(this as OrderItem, other);
  }

  @override
  int get hashCode {
    return OrderItemMapper.ensureInitialized().hashValue(this as OrderItem);
  }
}

extension OrderItemValueCopy<$R, $Out> on ObjectCopyWith<$R, OrderItem, $Out> {
  OrderItemCopyWith<$R, OrderItem, $Out> get $asOrderItem =>
      $base.as((v, t, t2) => _OrderItemCopyWithImpl(v, t, t2));
}

abstract class OrderItemCopyWith<$R, $In extends OrderItem, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  PackageAddonModelCopyWith<$R, PackageAddonModel, PackageAddonModel> get addon;
  $R call({String? id, PackageAddonModel? addon, int? quantity});
  OrderItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _OrderItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderItem, $Out>
    implements OrderItemCopyWith<$R, OrderItem, $Out> {
  _OrderItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderItem> $mapper =
      OrderItemMapper.ensureInitialized();
  @override
  PackageAddonModelCopyWith<$R, PackageAddonModel, PackageAddonModel>
      get addon => $value.addon.copyWith.$chain((v) => call(addon: v));
  @override
  $R call({String? id, PackageAddonModel? addon, int? quantity}) =>
      $apply(FieldCopyWithData({
        if (id != null) #id: id,
        if (addon != null) #addon: addon,
        if (quantity != null) #quantity: quantity
      }));
  @override
  OrderItem $make(CopyWithData data) => OrderItem(
      id: data.get(#id, or: $value.id),
      addon: data.get(#addon, or: $value.addon),
      quantity: data.get(#quantity, or: $value.quantity));

  @override
  OrderItemCopyWith<$R2, OrderItem, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _OrderItemCopyWithImpl($value, $cast, t);
}
