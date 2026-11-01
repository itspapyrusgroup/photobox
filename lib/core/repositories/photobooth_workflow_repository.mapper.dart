// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photobooth_workflow_repository.dart';

class NextStatusMapper extends EnumMapper<NextStatus> {
  NextStatusMapper._();

  static NextStatusMapper? _instance;
  static NextStatusMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = NextStatusMapper._());
    }
    return _instance!;
  }

  static NextStatus fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  NextStatus decode(dynamic value) {
    switch (value) {
      case 'TAKE_PICTURE':
        return NextStatus.takePicture;
      case 'EDIT_PHOTO':
        return NextStatus.editPhoto;
      case 'READY_TO_PRINT':
        return NextStatus.readyToPrint;
      case 'COMPLETED':
        return NextStatus.completed;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(NextStatus self) {
    switch (self) {
      case NextStatus.takePicture:
        return 'TAKE_PICTURE';
      case NextStatus.editPhoto:
        return 'EDIT_PHOTO';
      case NextStatus.readyToPrint:
        return 'READY_TO_PRINT';
      case NextStatus.completed:
        return 'COMPLETED';
    }
  }
}

extension NextStatusMapperExtension on NextStatus {
  String toValue() {
    NextStatusMapper.ensureInitialized();
    return MapperContainer.globals.toValue<NextStatus>(this) as String;
  }
}
