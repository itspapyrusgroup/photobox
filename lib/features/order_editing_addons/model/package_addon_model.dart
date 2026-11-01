import 'package:dart_mappable/dart_mappable.dart';

part 'package_addon_model.mapper.dart';

@MappableEnum(caseStyle: CaseStyle.upperSnakeCase)
enum AddonType { print, timerEditing }

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PackageAddonModel with PackageAddonModelMappable {
  const PackageAddonModel({
    required this.addons,
  });

  final AddonsModel addons;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class AddonsModel with AddonsModelMappable {
  const AddonsModel({
    required this.data,
  });

  final AddonsDataModel data;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class AddonsDataModel with AddonsDataModelMappable {
  const AddonsDataModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.type,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final int quantity;
  final AddonType type;
}
