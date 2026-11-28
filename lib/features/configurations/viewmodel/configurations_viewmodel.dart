import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/configurations_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/features/configurations/model/configurations_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/configurations/model/environment_model.dart';
import 'package:papyrusphotobox/features/configurations/repositories/configurations_local_repository.dart';
import 'package:papyrusphotobox/features/configurations/repositories/configurations_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'configurations_viewmodel.g.dart';

@riverpod
Future<List<String>> getPrinters(Ref ref) async {
  final res = await ref.watch(configurationsRepositoryProvider).printerList();
  return res.fold((l) => throw l, (r) => r);
}

@Riverpod(keepAlive: true)
class ConfigurationsViewmodel extends _$ConfigurationsViewmodel {
  late ConfigurationsLocalRepository _configurationsLocalRepository;
  late ConfigurationsNotifier _configurationsNotifier;

  final _initialState = const ConfigurationsViewmodelStateModel(
    environment: EnvironmentModel(),
    cameraRotation: CameraRotation.deg0,
    usedPrinter: null,
    ui: UiModel(activeTabIndex: 0),
  );

  @override
  ConfigurationsViewmodelStateModel build() {
    _configurationsLocalRepository =
        ref.watch(configurationsLocalRepositoryProvider);
    _configurationsNotifier =
        ref.watch(configurationsNotifierProvider.notifier);

    return _initialState;
  }

  Future<void> loadConfigurations() async {
    final configurations =
        _configurationsLocalRepository.getConfigurationsInStorage();
    _configurationsNotifier.setConfigurations(configurations);

    state = state.copyWith(
      environment: configurations.environment,
      cameraRotation:
          CameraRotation.fromDegrees(configurations.cameraRotationDegrees),
      usedPrinter: configurations.usedPrinter,
    );
  }

  Future<void> saveConfigurations() async {
    final configurations = ConfigurationsModel(
      environment: state.environment,
      cameraRotationDegrees: state.cameraRotation.degrees,
      usedPrinter: state.usedPrinter,
    );
    await _configurationsLocalRepository
        .saveConfigurationsToStorage(configurations);
  }

  Future<void> setEnvironment({
    String? deviceIp,
    String? bffApiUrl,
    String? bffApiKey,
    String? cameraApiUrl,
    String? cameraApiKey,
    String? photosPath,
    bool? cloudPhotos,
  }) async {
    state = state.copyWith(
        environment: state.environment.copyWith(
      deviceIp: deviceIp,
      bffApiUrl: bffApiUrl,
      bffApiKey: bffApiKey,
      cameraApiUrl: cameraApiUrl,
      cameraApiKey: cameraApiKey,
      photosPath: photosPath,
      cloudPhotos: cloudPhotos,
    ));
    await saveConfigurations();
  }

  Future<void> setCameraRotation(CameraRotation cameraRotation) async {
    state = state.copyWith(cameraRotation: cameraRotation);
    await saveConfigurations();
  }

  Future<void> setUsedPrinter(String? printer) async {
    state = state.copyWith(usedPrinter: printer);
    await saveConfigurations();
  }

  void setUiActiveTabIndex(int activeTabIndex) {
    state = state.copyWith(
      ui: state.ui.copyWith(activeTabIndex: activeTabIndex),
    );
  }

  Future<void> logout() async {
    await _configurationsLocalRepository
        .saveConfigurationsToStorage(const ConfigurationsModel());

    _configurationsNotifier.setConfigurations(const ConfigurationsModel());
    ref.invalidateSelf();
  }
}

@riverpod
class EnvironmentSubmissionViewmodel extends _$EnvironmentSubmissionViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<AppFailure, void>> saveEnvironment(
    EnvironmentModel environment,
  ) async {
    state = const AsyncValue.loading();

    final configurations = ref.read(configurationsNotifierProvider);
    final res = await TaskEither.tryCatch(
      () async {
        return await ref
            .read(configurationsLocalRepositoryProvider)
            .saveConfigurationsToStorage(configurations.copyWith(
              environment: environment,
            ));
      },
      (error, stackTrace) =>
          AppFailure('Error saving environment configurations: $error'),
    ).run();

    res.fold(
      (l) {
        state = AsyncValue.error(AppFailure(l.message), StackTrace.current);
      },
      (r) {
        final deviceConfigurations = ref.read(configurationsNotifierProvider);
        ref
            .read(configurationsNotifierProvider.notifier)
            .setConfigurations(deviceConfigurations.copyWith(
              environment: environment,
            ));
        ref.read(configurationsViewmodelProvider.notifier).setEnvironment(
              deviceIp: environment.deviceIp,
              bffApiUrl: environment.bffApiUrl,
              bffApiKey: environment.bffApiKey,
              cameraApiUrl: environment.cameraApiUrl,
              cameraApiKey: environment.cameraApiKey,
              photosPath: environment.photosPath,
              cloudPhotos: environment.cloudPhotos,
            );
        state = const AsyncValue.data(null);
      },
    );

    return res;
  }
}
