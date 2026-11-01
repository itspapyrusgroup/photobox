import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/service_page_model.dart';

part 'device_configurations_model.mapper.dart';

@MappableClass()
class DeviceConfigurationsModel with DeviceConfigurationsModelMappable {
  const DeviceConfigurationsModel({
    // this.branch,
    this.boothName,
    this.serviceType,
  });

  // final BranchModel? branch;
  final String? boothName;
  final ServicePageModel? serviceType;
}
