import 'package:dart_mappable/dart_mappable.dart';

part 'promotion_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PromotionModel with PromotionModelMappable {
  const PromotionModel({
    this.createdAt,
    this.createdBy,
    this.customerLimit,
    this.description,
    required this.discountType,
    required this.discountValue,
    required this.endDate,
    required this.id,
    this.maxDiscount,
    required this.name,
    required this.promotionTime,
    required this.quota,
    required this.remainingQuota,
    required this.startDate,
    required this.status,
    this.timeRange,
    this.type,
    this.updatedAt,
    this.updatedBy,
    this.voucherCode,
    this.isValid,
    this.timeToExpire,
  });

  final String? createdAt;
  final String? createdBy;
  final int? customerLimit;
  final String? description;

  /// Enum: "PERCENTAGE", "NOMINAL".
  final String discountType;
  final double discountValue;
  final String endDate;
  final String id;
  final double? maxDiscount;
  final String name;

  /// Enum: "ALL_TIME", "SPECIFIC_TIME".
  final String promotionTime;
  final int quota;
  final int remainingQuota;
  final String startDate;

  /// Enum: "ACTIVE", "INACTIVE".
  final String status;
  final TimeRangeModel? timeRange;

  /// Enum: "DISCOUNT", "VOUCHER".
  final String? type;
  final String? updatedAt;
  final String? updatedBy;
  final String? voucherCode;
  final bool? isValid;
  final String? timeToExpire;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class TimeRangeModel with TimeRangeModelMappable {
  const TimeRangeModel({
    required this.days,
    this.endTime,
    this.startTime,
  });

  /// E.g.,  "Monday", "Wednesday", "Friday".
  final List<String> days;

  /// E.g., "22:00:00".
  final String? endTime;

  /// E.g., "18:00:00".
  final String? startTime;
}
