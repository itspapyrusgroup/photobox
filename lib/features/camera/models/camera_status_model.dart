import 'package:dart_mappable/dart_mappable.dart';

part 'camera_status_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class CameraStatusModel with CameraStatusModelMappable {
  const CameraStatusModel({
    required this.camera,
    required this.connected,
  });

  final CameraModel camera;
  final bool connected;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class CameraModel with CameraModelMappable {
  const CameraModel({
    required this.storageDevicesSummary,
    required this.devicePropertySummary,
    // required this.property0d407,
    // required this.batteryLevel5001,
    required this.vendorExtensionId,
    // required this.property0d406,
    required this.displayFormats,
    required this.serialNumber,
    required this.version,
    required this.vendorExtensionDescription,
    required this.manufacturer,
    // required this.property0d402,
    // required this.property0d303,
    required this.deviceCapabilities,
    required this.model,
    required this.captureFormats,
  });

  final String storageDevicesSummary;
  final String devicePropertySummary;
  // final String property0d407;
  // final String batteryLevel5001;
  final String vendorExtensionId;
  // final String property0d406;
  final String displayFormats;
  final String serialNumber;
  final String version;
  final String vendorExtensionDescription;
  final String manufacturer;
  // final String property0d402;
  // final String property0d303;
  final String deviceCapabilities;
  final String model;
  final String captureFormats;
}

// Sample
// {
//   "camera": {
//     "storage_devices_summary": "",
//     "device_property_summary": "",
//     "property_0xd407": "(read only) (type=0x6) 1",
//     "battery_level_0x5001_": "(read only) (type=0x2) Enumeration [100,0,75,0,50] value: 100% (100)",
//     "vendor_extension_id": "0xb (1.0)",
//     "property_0xd406": "(readwrite) (type=0xffff) 'Windows/10.0.26100 MTPClassDriver/10.0.26100.0'",
//     "display_formats": "Association/Directory, Script, DPOF, MS AVI, MS Wave, JPEG, CRW, Unknown(b103), Unknown(bf02), Defined Type, Unknown(b104), Unknown(b105)",
//     "serial_number": "df7ae8bcb554463985a89fb442377b26",
//     "version": "3-1.0.1",
//     "vendor_extension_description": "",
//     "manufacturer": "Canon Inc.",
//     "property_0xd402": "(read only) (type=0xffff) 'Canon EOS 1300D'",
//     "property_0xd303": "(read only) (type=0x2) 1",
//     "device_capabilities": "",
//     "model": "Canon EOS 1300D",
//     "capture_formats": "JPEG"
//   },
//   "connected": true
// }
