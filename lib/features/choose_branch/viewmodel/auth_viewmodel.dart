import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_notifier.dart';
import 'package:papyrusphotobox/features/choose_branch/model/device_activation_response_model.dart';
import 'package:papyrusphotobox/features/choose_branch/repositories/auth_local_repository.dart';
import 'package:papyrusphotobox/features/choose_branch/repositories/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_viewmodel.g.dart';

@riverpod
class AuthViewmodel extends _$AuthViewmodel {
  late AuthRepository _authRepository;
  late AuthLocalRepository _authLocalRepository;
  late BranchNotifier _branchNotifier;
  late DeviceNotifier _deviceNotifier;

  @override
  Future<void> build() async {
    _authRepository = ref.watch(authRepositoryProvider);
    _authLocalRepository = ref.watch(authLocalRepositoryProvider);
    _branchNotifier = ref.watch(branchNotifierProvider.notifier);
    _deviceNotifier = ref.watch(deviceNotifierProvider.notifier);
    return;
  }

  Future<void> loadCurrentAuth() async {
    state = const AsyncValue.loading();

    final branch = _authLocalRepository.getBranchInStorage();
    final device = _authLocalRepository.getDeviceInStorage();

    _branchNotifier.setBranch(branch);
    _deviceNotifier.setDevice(device);

    state = const AsyncValue.data(null);
  }

  Future<Either<Failure, DeviceActivationResponseModel>> activateDevice({
    required int branchCode,
    required int verificationCode,
  }) async {
    state = const AsyncValue.loading();

    final res = await _authRepository.activateDevice(
      branchCode: branchCode,
      verificationCode: verificationCode,
    );

    if (res.isLeft()) {
      final failure = res.fold(
          (failure) => failure, (_) => AppFailure('Activation failed.'));
      state = AsyncValue.error(AppFailure(failure.message), StackTrace.current);
      return res;
    }

    final activated =
        res.getOrElse((_) => throw StateError('Activation failed.'));
    await _activationSuccess(activated);
    // Finish the async notifier before changing providers watched by GoRouter.
    // Those changes redirect away from the form and dispose its text fields.
    state = const AsyncValue.data(null);
    _branchNotifier.setBranch(activated.branch);
    _deviceNotifier.setDevice(activated.device);

    return res;
  }

  Future<void> _activationSuccess(DeviceActivationResponseModel result) async {
    await Future.wait([
      _authLocalRepository.saveCurrentBranchToStorage(result.branch),
      _authLocalRepository.saveCurrentDeviceToStorage(result.device),
    ]);
  }

  Future<void> logout() async {
    await Future.wait([
      _authLocalRepository.saveCurrentBranchToStorage(null),
      _authLocalRepository.saveCurrentDeviceToStorage(null),
    ]);

    _branchNotifier.setBranch(null);
    _deviceNotifier.setDevice(null);
  }
}
