import 'package:dart_mappable/dart_mappable.dart';

part 'device_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class DeviceModel with DeviceModelMappable {
  const DeviceModel({
    required this.deviceId,
    required this.deviceName,
    required this.uniqueCode,
    required this.branchId,
  });

  final int deviceId;
  final String deviceName;
  final String uniqueCode;
  final int branchId;
}
