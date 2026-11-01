import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/model/branch_model.dart';
import 'package:papyrusphotobox/core/model/device_model.dart';
import 'package:papyrusphotobox/core/providers/shared_prefs_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_local_repository.g.dart';

@riverpod
AuthLocalRepository authLocalRepository(Ref ref) => AuthLocalRepository(ref);

class AuthLocalRepository {
  const AuthLocalRepository(this._ref);

  final Ref _ref;

  Future<void> saveCurrentBranchToStorage(BranchModel? branch) async {
    if (branch != null) {
      await _ref
          .read(sharedPrefsNotifierProvider)
          ?.setString('branch', branch.toJson());
    } else {
      await _ref.read(sharedPrefsNotifierProvider)?.remove('branch');
    }
  }

  BranchModel? getBranchInStorage() {
    final branch = _ref.read(sharedPrefsNotifierProvider)?.getString('branch');

    if (branch != null) {
      return BranchModelMapper.fromJson(branch);
    }

    return null;
  }

  Future<void> saveCurrentDeviceToStorage(DeviceModel? device) async {
    if (device != null) {
      await _ref
          .read(sharedPrefsNotifierProvider)
          ?.setString('device', device.toJson());
    } else {
      await _ref.read(sharedPrefsNotifierProvider)?.remove('device');
    }
  }

  DeviceModel? getDeviceInStorage() {
    final device = _ref.read(sharedPrefsNotifierProvider)?.getString('device');

    if (device != null) {
      return DeviceModelMapper.fromJson(device);
    }

    return null;
  }
}
