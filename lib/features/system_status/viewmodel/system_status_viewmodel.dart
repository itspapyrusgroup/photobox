import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/providers/device_notifier.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';
import 'package:papyrusphotobox/features/system_status/model/network_status_model.dart';
import 'package:papyrusphotobox/features/system_status/model/system_status_model.dart';
import 'package:papyrusphotobox/features/system_status/repository/system_status_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'system_status_viewmodel.g.dart';

// TODO: Handle potential errors
@riverpod
Future<SystemStatusModel> getSystemStatus(Ref ref) async {
  // return const SystemStatusModel(
  //   cameraStatus: CameraStatus.disconnected,
  //   cpuUsage: 0,
  //   diskUsage: 0,
  //   hasInternet: false,
  //   hasPrinter: false,
  //   ipService: '',
  //   localNetwork: false,
  //   memoryUsage: 0,
  //   deviceId: 0,
  // );

  final res = await ref.watch(systemStatusRepositoryProvider).getSystemStatus();
  return res.fold((l) {
    debugPrint('getSystemStatus error: ${l.message} - rerunning...');
    return getSystemStatus(ref);
  }, (r) => r);
}

@riverpod
Future<String> getPrinterStatus(Ref ref) async {
  final printer =
      ref.watch(configurationsViewmodelProvider.select((v) => v.usedPrinter));
  final isAvailable =
      await ref.watch(getIsPrinterAvailableProvider(printer ?? '').future);

  if (printer == null) return 'No printer selected';
  if (isAvailable) {
    return printer;
  } else {
    return 'Disconnected';
  }
}

@riverpod
Future<String> getAppVersion(Ref ref) async {
  final res = await ref
      .watch(systemStatusRepositoryProvider.select((v) => v.getAppVersion()));

  return switch (res) {
    Left(value: final l) => throw l.message,
    Right(value: final r) => r,
  };
}

@riverpod
String getOperatingSystemVersion(Ref ref) {
  return ref.watch(systemStatusRepositoryProvider).getOperatingSystemVersion();
}

@riverpod
class NetworkStatusViewmodel extends _$NetworkStatusViewmodel {
  @override
  Future<NetworkStatusModel> build(NetworkType type) async {
    final service = ref.read(systemStatusRepositoryProvider);
    var disposed = false;
    var inFlight = false;

    // Timer didaftarkan SEBELUM await apa pun. Sebelumnya timer dibuat setelah await dan onDispose didaftarkan
    // sesudahnya: bila provider sudah dibuang selama menunggu, timer tidak pernah dibatalkan. Heartbeat membaca provider
    // ini tiap 5 menit, sehingga timer yatim menumpuk (tiap 5 detik masing-masing membuka koneksi) sampai
    // "Too many open files".
    final timer = Timer.periodic(const Duration(seconds: 5), (_) async {
      // Lewati bila pengecekan sebelumnya belum selesai (jangan menumpuk permintaan).
      if (inFlight || disposed) return;
      inFlight = true;
      try {
        final newStatus = await service.getNetworkStatus(type);
        if (!disposed) state = AsyncValue.data(newStatus);
      } finally {
        inFlight = false;
      }
    });
    ref.onDispose(() {
      disposed = true;
      timer.cancel();
    });

    return service.getNetworkStatus(type);
  }
}

@riverpod
class SystemMonitoringViewmodel extends _$SystemMonitoringViewmodel {
  Timer? _timer;

  @override
  Future<void> build() async {}

  Future<void> startMonitoring() async {
    try {
      await _monitor();
      _timer = Timer.periodic(const Duration(minutes: 5), (_) => _monitor());
    } catch (e) {
      debugPrint('[SystemMonitoringViewmodel]: $e');
    }
  }

  Future<void> stopMonitoring() async => _timer?.cancel();

  Future<void> _monitor() async {
    final canMonitor = ref.read(deviceNotifierProvider) != null;
    if (!canMonitor) return;

    state = const AsyncValue.loading();
    final status = await ref.read(getSystemStatusProvider.future);
    ref.read(systemStatusRepositoryProvider).sendSystemStatus(status);
    state = const AsyncValue.data(null);
  }
}
