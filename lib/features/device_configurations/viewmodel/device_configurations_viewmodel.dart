import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/device_configurations_model.dart';
import 'package:papyrusphotobox/core/model/service_page_model.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/features/device_configurations/repositories/device_configurations_local_repository.dart';
import 'package:papyrusphotobox/features/device_configurations/repositories/device_configurations_repository.dart';
import 'package:papyrusphotobox/features/device_configurations/repositories/service_pages_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_configurations_viewmodel.g.dart';

@riverpod
Future<List<ServicePageModel>> getServicePages(Ref ref) async {
  final localRepository = ref.watch(servicePagesLocalRepositoryProvider);
  final res =
      await ref.watch(deviceConfigurationsRepositoryProvider).getServicePages();
  return await res.fold(
    (failure) async {
      final cachedServicePages = localRepository.read();
      if (cachedServicePages != null) return cachedServicePages;
      throw failure;
    },
    (servicePages) async {
      await localRepository.write(servicePages);
      return servicePages;
    },
  );
}

@riverpod
class DeviceConfigurationsViewmodel extends _$DeviceConfigurationsViewmodel {
  late DeviceConfigurationsNotifier _deviceConfigurationsNotifier;
  late DeviceConfigurationsLocalRepository _deviceConfigurationsLocalRepository;

  @override
  void build() {
    _deviceConfigurationsNotifier =
        ref.watch(deviceConfigurationsNotifierProvider.notifier);
    _deviceConfigurationsLocalRepository =
        ref.watch(deviceConfigurationsLocalRepositoryProvider);
  }

  Future<void> loadDeviceConfigurations() async {
    final deviceConfigurations =
        _deviceConfigurationsLocalRepository.getDeviceConfigurationsInStorage();
    _deviceConfigurationsNotifier
        .setDeviceConfigurations(DeviceConfigurationsModel(
      boothName: deviceConfigurations?.boothName,
      serviceType: deviceConfigurations?.serviceType,
    ));
  }

  Future<void> logout() async {
    await ref
        .read(deviceConfigurationsLocalRepositoryProvider)
        .saveDeviceConfigurationsToStorage(null);

    _deviceConfigurationsNotifier
        .setDeviceConfigurations(const DeviceConfigurationsModel(
      boothName: null,
      serviceType: null,
    ));
  }
}

@riverpod
class BoothNameSubmissionViewmodel extends _$BoothNameSubmissionViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<AppFailure, void>> saveBoothName(String boothName) async {
    state = const AsyncValue.loading();

    final deviceConfigurations = ref.read(deviceConfigurationsNotifierProvider);
    final res = await TaskEither.tryCatch(
      () async {
        return await ref
            .read(deviceConfigurationsLocalRepositoryProvider)
            .saveDeviceConfigurationsToStorage(deviceConfigurations.copyWith(
              boothName: boothName,
            ));
      },
      (error, stackTrace) =>
          AppFailure('Error saving booth configuration: $error'),
    ).run();

    res.fold(
      (l) {
        state = AsyncValue.error(AppFailure(l.message), StackTrace.current);
      },
      (r) {
        final deviceConfigurations =
            ref.read(deviceConfigurationsNotifierProvider);
        ref
            .read(deviceConfigurationsNotifierProvider.notifier)
            .setDeviceConfigurations(deviceConfigurations.copyWith(
              boothName: boothName,
            ));
        state = const AsyncValue.data(null);
      },
    );

    return res;
  }
}

@riverpod
class ServiceTypeSubmissionViewmodel extends _$ServiceTypeSubmissionViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<AppFailure, void>> saveServiceType(
    ServicePageModel servicePage,
  ) async {
    state = const AsyncValue.loading();

    final deviceConfigurations = ref.read(deviceConfigurationsNotifierProvider);
    final res = await TaskEither.tryCatch(
      () async {
        return await ref
            .read(deviceConfigurationsLocalRepositoryProvider)
            .saveDeviceConfigurationsToStorage(deviceConfigurations.copyWith(
              serviceType: servicePage,
            ));
      },
      (error, stackTrace) => AppFailure('Error saving service type: $error'),
    ).run();

    res.fold(
      (l) {
        state = AsyncValue.error(AppFailure(l.message), StackTrace.current);
      },
      (r) {
        final deviceConfigurations =
            ref.read(deviceConfigurationsNotifierProvider);
        ref
            .read(deviceConfigurationsNotifierProvider.notifier)
            .setDeviceConfigurations(deviceConfigurations.copyWith(
              serviceType: servicePage,
            ));
        state = const AsyncValue.data(null);
      },
    );

    return res;
  }
}
