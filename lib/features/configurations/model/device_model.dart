import 'package:dart_mappable/dart_mappable.dart';

part 'device_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
sealed class DeviceModel with DeviceModelMappable {
  const DeviceModel({
    required this.id,
    required this.name,
  });

  final int id;
  final String name;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class CameraModel extends DeviceModel with CameraModelMappable {
  const CameraModel({
    required super.id,
    required super.name,
  });
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PrinterModel extends DeviceModel with PrinterModelMappable {
  const PrinterModel({
    required super.id,
    required super.name,
  });
}
