import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/features/order/model/package_model.dart';

part 'service_package_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class ServicePackageModel with ServicePackageModelMappable {
  const ServicePackageModel({
    required this.serviceId,
    required this.serviceName,
    required this.packages,
  });

  final int serviceId;
  final String serviceName;
  final List<PackageModel> packages;
}
