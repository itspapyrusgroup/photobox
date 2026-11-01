import 'package:dart_mappable/dart_mappable.dart';

part 'booth_configuration_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class BoothConfigurationModel with BoothConfigurationModelMappable {
  const BoothConfigurationModel({required this.boothName});

  final String boothName;
}
