import 'package:dart_mappable/dart_mappable.dart';

part 'service_page_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class ServicePageModel with ServicePageModelMappable {
  const ServicePageModel({
    required this.autoPrint,
    required this.backgroundPageActive,
    required this.directEdit,
    required this.directOrder,
    required this.filterPageActive,
    required this.id,
    required this.layoutPageActive,
    required this.serviceTypeName,
    required this.stickerPageActive,
  });

  final bool autoPrint;
  final bool backgroundPageActive;
  final bool directEdit;
  final bool directOrder;
  final bool filterPageActive;
  final String id;
  final bool layoutPageActive;
  final String serviceTypeName;
  final bool stickerPageActive;
}
