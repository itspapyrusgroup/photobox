import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';

void main() {
  test('satu atau dua kegagalan status tidak dianggap putus', () {
    expect(
      shouldKeepCameraStatus(hasPreviousStatus: true, consecutiveFailures: 1),
      isTrue,
    );
    expect(
      shouldKeepCameraStatus(hasPreviousStatus: true, consecutiveFailures: 2),
      isTrue,
    );
  });

  test('kegagalan ketiga berturut-turut dianggap putus', () {
    expect(
      shouldKeepCameraStatus(
        hasPreviousStatus: true,
        consecutiveFailures: kCameraStatusFailuresBeforeDisconnect,
      ),
      isFalse,
    );
  });

  test('tanpa status baik sebelumnya, kegagalan langsung dilaporkan', () {
    expect(
      shouldKeepCameraStatus(hasPreviousStatus: false, consecutiveFailures: 1),
      isFalse,
    );
  });
}
