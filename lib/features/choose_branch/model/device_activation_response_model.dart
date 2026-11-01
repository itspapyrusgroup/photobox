import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/device_model.dart';
import 'package:papyrusphotobox/core/model/branch_model.dart';

part 'device_activation_response_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class DeviceActivationResponseModel with DeviceActivationResponseModelMappable {
  const DeviceActivationResponseModel({
    required this.branch,
    required this.device,
    required this.result,
  });

  final BranchModel branch;
  final DeviceModel device;
  final String result;
}
