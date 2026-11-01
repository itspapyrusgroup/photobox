import 'package:dart_mappable/dart_mappable.dart';

part 'addon_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class AddonModel with AddonModelMappable {
  const AddonModel({
    required this.addOnId,
    required this.addOnName,
    required this.price,
    required this.type,
  });

  final String addOnId;
  final String addOnName;
  final int price;
  final String type;
}
