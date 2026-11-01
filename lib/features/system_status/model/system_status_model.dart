import 'package:dart_mappable/dart_mappable.dart';

part 'system_status_model.mapper.dart';

@MappableEnum(caseStyle: CaseStyle.upperSnakeCase)
enum CameraStatus { connected, disconnected }

@MappableClass(caseStyle: CaseStyle.snakeCase)
class SystemStatusModel with SystemStatusModelMappable {
  const SystemStatusModel({
    required this.deviceId,
    required this.ipService,
    required this.cameraStatus,
    required this.hasPrinter,
    required this.cpuUsage,
    required this.memoryUsage,
    required this.diskUsage,
    required this.localNetwork,
    required this.hasInternet,
  });

  final int deviceId;
  final String ipService;
  final CameraStatus cameraStatus;
  final bool hasPrinter;
  final double cpuUsage;
  final double memoryUsage;
  final double diskUsage;
  final bool localNetwork;
  final bool hasInternet;
}

// {
//   "device_id": 1,
//   "ip_service": "192.168.1.10",
//   "camera_status": "CONNECTED",
//   "has_printer": true,
//   "cpu_usage": 25.3,
//   "memory_usage": 60.1,
//   "disk_usage": 40,
//   "local_network": true,
//   "has_internet": true
// }
