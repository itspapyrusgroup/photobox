// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'promotion_model.dart';

class PromotionModelMapper extends ClassMapperBase<PromotionModel> {
  PromotionModelMapper._();

  static PromotionModelMapper? _instance;
  static PromotionModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PromotionModelMapper._());
      TimeRangeModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PromotionModel';

  static String? _$createdAt(PromotionModel v) => v.createdAt;
  static const Field<PromotionModel, String> _f$createdAt =
      Field('createdAt', _$createdAt, key: 'created_at', opt: true);
  static String? _$createdBy(PromotionModel v) => v.createdBy;
  static const Field<PromotionModel, String> _f$createdBy =
      Field('createdBy', _$createdBy, key: 'created_by', opt: true);
  static int? _$customerLimit(PromotionModel v) => v.customerLimit;
  static const Field<PromotionModel, int> _f$customerLimit =
      Field('customerLimit', _$customerLimit, key: 'customer_limit', opt: true);
  static String? _$description(PromotionModel v) => v.description;
  static const Field<PromotionModel, String> _f$description =
      Field('description', _$description, opt: true);
  static String _$discountType(PromotionModel v) => v.discountType;
  static const Field<PromotionModel, String> _f$discountType =
      Field('discountType', _$discountType, key: 'discount_type');
  static double _$discountValue(PromotionModel v) => v.discountValue;
  static const Field<PromotionModel, double> _f$discountValue =
      Field('discountValue', _$discountValue, key: 'discount_value');
  static String _$endDate(PromotionModel v) => v.endDate;
  static const Field<PromotionModel, String> _f$endDate =
      Field('endDate', _$endDate, key: 'end_date');
  static String _$id(PromotionModel v) => v.id;
  static const Field<PromotionModel, String> _f$id = Field('id', _$id);
  static double? _$maxDiscount(PromotionModel v) => v.maxDiscount;
  static const Field<PromotionModel, double> _f$maxDiscount =
      Field('maxDiscount', _$maxDiscount, key: 'max_discount', opt: true);
  static String _$name(PromotionModel v) => v.name;
  static const Field<PromotionModel, String> _f$name = Field('name', _$name);
  static String _$promotionTime(PromotionModel v) => v.promotionTime;
  static const Field<PromotionModel, String> _f$promotionTime =
      Field('promotionTime', _$promotionTime, key: 'promotion_time');
  static int _$quota(PromotionModel v) => v.quota;
  static const Field<PromotionModel, int> _f$quota = Field('quota', _$quota);
  static int _$remainingQuota(PromotionModel v) => v.remainingQuota;
  static const Field<PromotionModel, int> _f$remainingQuota =
      Field('remainingQuota', _$remainingQuota, key: 'remaining_quota');
  static String _$startDate(PromotionModel v) => v.startDate;
  static const Field<PromotionModel, String> _f$startDate =
      Field('startDate', _$startDate, key: 'start_date');
  static String _$status(PromotionModel v) => v.status;
  static const Field<PromotionModel, String> _f$status =
      Field('status', _$status);
  static TimeRangeModel? _$timeRange(PromotionModel v) => v.timeRange;
  static const Field<PromotionModel, TimeRangeModel> _f$timeRange =
      Field('timeRange', _$timeRange, key: 'time_range', opt: true);
  static String? _$type(PromotionModel v) => v.type;
  static const Field<PromotionModel, String> _f$type =
      Field('type', _$type, opt: true);
  static String? _$updatedAt(PromotionModel v) => v.updatedAt;
  static const Field<PromotionModel, String> _f$updatedAt =
      Field('updatedAt', _$updatedAt, key: 'updated_at', opt: true);
  static String? _$updatedBy(PromotionModel v) => v.updatedBy;
  static const Field<PromotionModel, String> _f$updatedBy =
      Field('updatedBy', _$updatedBy, key: 'updated_by', opt: true);
  static String? _$voucherCode(PromotionModel v) => v.voucherCode;
  static const Field<PromotionModel, String> _f$voucherCode =
      Field('voucherCode', _$voucherCode, key: 'voucher_code', opt: true);
  static bool? _$isValid(PromotionModel v) => v.isValid;
  static const Field<PromotionModel, bool> _f$isValid =
      Field('isValid', _$isValid, key: 'is_valid', opt: true);
  static String? _$timeToExpire(PromotionModel v) => v.timeToExpire;
  static const Field<PromotionModel, String> _f$timeToExpire =
      Field('timeToExpire', _$timeToExpire, key: 'time_to_expire', opt: true);

  @override
  final MappableFields<PromotionModel> fields = const {
    #createdAt: _f$createdAt,
    #createdBy: _f$createdBy,
    #customerLimit: _f$customerLimit,
    #description: _f$description,
    #discountType: _f$discountType,
    #discountValue: _f$discountValue,
    #endDate: _f$endDate,
    #id: _f$id,
    #maxDiscount: _f$maxDiscount,
    #name: _f$name,
    #promotionTime: _f$promotionTime,
    #quota: _f$quota,
    #remainingQuota: _f$remainingQuota,
    #startDate: _f$startDate,
    #status: _f$status,
    #timeRange: _f$timeRange,
    #type: _f$type,
    #updatedAt: _f$updatedAt,
    #updatedBy: _f$updatedBy,
    #voucherCode: _f$voucherCode,
    #isValid: _f$isValid,
    #timeToExpire: _f$timeToExpire,
  };

  static PromotionModel _instantiate(DecodingData data) {
    return PromotionModel(
        createdAt: data.dec(_f$createdAt),
        createdBy: data.dec(_f$createdBy),
        customerLimit: data.dec(_f$customerLimit),
        description: data.dec(_f$description),
        discountType: data.dec(_f$discountType),
        discountValue: data.dec(_f$discountValue),
        endDate: data.dec(_f$endDate),
        id: data.dec(_f$id),
        maxDiscount: data.dec(_f$maxDiscount),
        name: data.dec(_f$name),
        promotionTime: data.dec(_f$promotionTime),
        quota: data.dec(_f$quota),
        remainingQuota: data.dec(_f$remainingQuota),
        startDate: data.dec(_f$startDate),
        status: data.dec(_f$status),
        timeRange: data.dec(_f$timeRange),
        type: data.dec(_f$type),
        updatedAt: data.dec(_f$updatedAt),
        updatedBy: data.dec(_f$updatedBy),
        voucherCode: data.dec(_f$voucherCode),
        isValid: data.dec(_f$isValid),
        timeToExpire: data.dec(_f$timeToExpire));
  }

  @override
  final Function instantiate = _instantiate;

  static PromotionModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PromotionModel>(map);
  }

  static PromotionModel fromJson(String json) {
    return ensureInitialized().decodeJson<PromotionModel>(json);
  }
}

mixin PromotionModelMappable {
  String toJson() {
    return PromotionModelMapper.ensureInitialized()
        .encodeJson<PromotionModel>(this as PromotionModel);
  }

  Map<String, dynamic> toMap() {
    return PromotionModelMapper.ensureInitialized()
        .encodeMap<PromotionModel>(this as PromotionModel);
  }

  PromotionModelCopyWith<PromotionModel, PromotionModel, PromotionModel>
      get copyWith => _PromotionModelCopyWithImpl(
          this as PromotionModel, $identity, $identity);
  @override
  String toString() {
    return PromotionModelMapper.ensureInitialized()
        .stringifyValue(this as PromotionModel);
  }

  @override
  bool operator ==(Object other) {
    return PromotionModelMapper.ensureInitialized()
        .equalsValue(this as PromotionModel, other);
  }

  @override
  int get hashCode {
    return PromotionModelMapper.ensureInitialized()
        .hashValue(this as PromotionModel);
  }
}

extension PromotionModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PromotionModel, $Out> {
  PromotionModelCopyWith<$R, PromotionModel, $Out> get $asPromotionModel =>
      $base.as((v, t, t2) => _PromotionModelCopyWithImpl(v, t, t2));
}

abstract class PromotionModelCopyWith<$R, $In extends PromotionModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  TimeRangeModelCopyWith<$R, TimeRangeModel, TimeRangeModel>? get timeRange;
  $R call(
      {String? createdAt,
      String? createdBy,
      int? customerLimit,
      String? description,
      String? discountType,
      double? discountValue,
      String? endDate,
      String? id,
      double? maxDiscount,
      String? name,
      String? promotionTime,
      int? quota,
      int? remainingQuota,
      String? startDate,
      String? status,
      TimeRangeModel? timeRange,
      String? type,
      String? updatedAt,
      String? updatedBy,
      String? voucherCode,
      bool? isValid,
      String? timeToExpire});
  PromotionModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PromotionModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PromotionModel, $Out>
    implements PromotionModelCopyWith<$R, PromotionModel, $Out> {
  _PromotionModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PromotionModel> $mapper =
      PromotionModelMapper.ensureInitialized();
  @override
  TimeRangeModelCopyWith<$R, TimeRangeModel, TimeRangeModel>? get timeRange =>
      $value.timeRange?.copyWith.$chain((v) => call(timeRange: v));
  @override
  $R call(
          {Object? createdAt = $none,
          Object? createdBy = $none,
          Object? customerLimit = $none,
          Object? description = $none,
          String? discountType,
          double? discountValue,
          String? endDate,
          String? id,
          Object? maxDiscount = $none,
          String? name,
          String? promotionTime,
          int? quota,
          int? remainingQuota,
          String? startDate,
          String? status,
          Object? timeRange = $none,
          Object? type = $none,
          Object? updatedAt = $none,
          Object? updatedBy = $none,
          Object? voucherCode = $none,
          Object? isValid = $none,
          Object? timeToExpire = $none}) =>
      $apply(FieldCopyWithData({
        if (createdAt != $none) #createdAt: createdAt,
        if (createdBy != $none) #createdBy: createdBy,
        if (customerLimit != $none) #customerLimit: customerLimit,
        if (description != $none) #description: description,
        if (discountType != null) #discountType: discountType,
        if (discountValue != null) #discountValue: discountValue,
        if (endDate != null) #endDate: endDate,
        if (id != null) #id: id,
        if (maxDiscount != $none) #maxDiscount: maxDiscount,
        if (name != null) #name: name,
        if (promotionTime != null) #promotionTime: promotionTime,
        if (quota != null) #quota: quota,
        if (remainingQuota != null) #remainingQuota: remainingQuota,
        if (startDate != null) #startDate: startDate,
        if (status != null) #status: status,
        if (timeRange != $none) #timeRange: timeRange,
        if (type != $none) #type: type,
        if (updatedAt != $none) #updatedAt: updatedAt,
        if (updatedBy != $none) #updatedBy: updatedBy,
        if (voucherCode != $none) #voucherCode: voucherCode,
        if (isValid != $none) #isValid: isValid,
        if (timeToExpire != $none) #timeToExpire: timeToExpire
      }));
  @override
  PromotionModel $make(CopyWithData data) => PromotionModel(
      createdAt: data.get(#createdAt, or: $value.createdAt),
      createdBy: data.get(#createdBy, or: $value.createdBy),
      customerLimit: data.get(#customerLimit, or: $value.customerLimit),
      description: data.get(#description, or: $value.description),
      discountType: data.get(#discountType, or: $value.discountType),
      discountValue: data.get(#discountValue, or: $value.discountValue),
      endDate: data.get(#endDate, or: $value.endDate),
      id: data.get(#id, or: $value.id),
      maxDiscount: data.get(#maxDiscount, or: $value.maxDiscount),
      name: data.get(#name, or: $value.name),
      promotionTime: data.get(#promotionTime, or: $value.promotionTime),
      quota: data.get(#quota, or: $value.quota),
      remainingQuota: data.get(#remainingQuota, or: $value.remainingQuota),
      startDate: data.get(#startDate, or: $value.startDate),
      status: data.get(#status, or: $value.status),
      timeRange: data.get(#timeRange, or: $value.timeRange),
      type: data.get(#type, or: $value.type),
      updatedAt: data.get(#updatedAt, or: $value.updatedAt),
      updatedBy: data.get(#updatedBy, or: $value.updatedBy),
      voucherCode: data.get(#voucherCode, or: $value.voucherCode),
      isValid: data.get(#isValid, or: $value.isValid),
      timeToExpire: data.get(#timeToExpire, or: $value.timeToExpire));

  @override
  PromotionModelCopyWith<$R2, PromotionModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PromotionModelCopyWithImpl($value, $cast, t);
}

class TimeRangeModelMapper extends ClassMapperBase<TimeRangeModel> {
  TimeRangeModelMapper._();

  static TimeRangeModelMapper? _instance;
  static TimeRangeModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = TimeRangeModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'TimeRangeModel';

  static List<String> _$days(TimeRangeModel v) => v.days;
  static const Field<TimeRangeModel, List<String>> _f$days =
      Field('days', _$days);
  static String? _$endTime(TimeRangeModel v) => v.endTime;
  static const Field<TimeRangeModel, String> _f$endTime =
      Field('endTime', _$endTime, key: 'end_time', opt: true);
  static String? _$startTime(TimeRangeModel v) => v.startTime;
  static const Field<TimeRangeModel, String> _f$startTime =
      Field('startTime', _$startTime, key: 'start_time', opt: true);

  @override
  final MappableFields<TimeRangeModel> fields = const {
    #days: _f$days,
    #endTime: _f$endTime,
    #startTime: _f$startTime,
  };

  static TimeRangeModel _instantiate(DecodingData data) {
    return TimeRangeModel(
        days: data.dec(_f$days),
        endTime: data.dec(_f$endTime),
        startTime: data.dec(_f$startTime));
  }

  @override
  final Function instantiate = _instantiate;

  static TimeRangeModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TimeRangeModel>(map);
  }

  static TimeRangeModel fromJson(String json) {
    return ensureInitialized().decodeJson<TimeRangeModel>(json);
  }
}

mixin TimeRangeModelMappable {
  String toJson() {
    return TimeRangeModelMapper.ensureInitialized()
        .encodeJson<TimeRangeModel>(this as TimeRangeModel);
  }

  Map<String, dynamic> toMap() {
    return TimeRangeModelMapper.ensureInitialized()
        .encodeMap<TimeRangeModel>(this as TimeRangeModel);
  }

  TimeRangeModelCopyWith<TimeRangeModel, TimeRangeModel, TimeRangeModel>
      get copyWith => _TimeRangeModelCopyWithImpl(
          this as TimeRangeModel, $identity, $identity);
  @override
  String toString() {
    return TimeRangeModelMapper.ensureInitialized()
        .stringifyValue(this as TimeRangeModel);
  }

  @override
  bool operator ==(Object other) {
    return TimeRangeModelMapper.ensureInitialized()
        .equalsValue(this as TimeRangeModel, other);
  }

  @override
  int get hashCode {
    return TimeRangeModelMapper.ensureInitialized()
        .hashValue(this as TimeRangeModel);
  }
}

extension TimeRangeModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TimeRangeModel, $Out> {
  TimeRangeModelCopyWith<$R, TimeRangeModel, $Out> get $asTimeRangeModel =>
      $base.as((v, t, t2) => _TimeRangeModelCopyWithImpl(v, t, t2));
}

abstract class TimeRangeModelCopyWith<$R, $In extends TimeRangeModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get days;
  $R call({List<String>? days, String? endTime, String? startTime});
  TimeRangeModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _TimeRangeModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TimeRangeModel, $Out>
    implements TimeRangeModelCopyWith<$R, TimeRangeModel, $Out> {
  _TimeRangeModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TimeRangeModel> $mapper =
      TimeRangeModelMapper.ensureInitialized();
  @override
  ListCopyWith<$R, String, ObjectCopyWith<$R, String, String>> get days =>
      ListCopyWith($value.days, (v, t) => ObjectCopyWith(v, $identity, t),
          (v) => call(days: v));
  @override
  $R call(
          {List<String>? days,
          Object? endTime = $none,
          Object? startTime = $none}) =>
      $apply(FieldCopyWithData({
        if (days != null) #days: days,
        if (endTime != $none) #endTime: endTime,
        if (startTime != $none) #startTime: startTime
      }));
  @override
  TimeRangeModel $make(CopyWithData data) => TimeRangeModel(
      days: data.get(#days, or: $value.days),
      endTime: data.get(#endTime, or: $value.endTime),
      startTime: data.get(#startTime, or: $value.startTime));

  @override
  TimeRangeModelCopyWith<$R2, TimeRangeModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _TimeRangeModelCopyWithImpl($value, $cast, t);
}
