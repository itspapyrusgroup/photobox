import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/features/order/model/addon_model.dart';
import 'package:papyrusphotobox/features/order/model/promotion_model.dart';

part 'package_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PackageModel with PackageModelMappable {
  const PackageModel({
    required this.addOns,
    required this.description,
    this.image,
    this.isDiscounted,
    required this.packageId,
    required this.packageName,
    required this.price,
    this.promotion,
  });

  final List<AddonModel> addOns;
  final String description;
  final String? image;
  final bool? isDiscounted;
  final int packageId;
  final String packageName;
  final int price;
  final PromotionModel? promotion;
}
