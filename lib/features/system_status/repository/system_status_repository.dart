import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_notifier.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/utils/system_metrics.dart';
import 'package:papyrusphotobox/features/camera/models/camera_status_model.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';
import 'package:papyrusphotobox/features/system_status/model/network_status_model.dart';
import 'package:papyrusphotobox/features/system_status/model/system_status_model.dart';
import 'package:papyrusphotobox/features/system_status/viewmodel/system_status_viewmodel.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'system_status_repository.g.dart';

enum NetworkType { wifi, internet }

@riverpod
SystemStatusRepository systemStatusRepository(Ref ref) =>
    SystemStatusRepository(ref);

class SystemStatusRepository {
  const SystemStatusRepository(this._ref);

  final Ref _ref;

  Future<Either<AppFailure, SystemStatusModel>> getSystemStatus() async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final deviceId = _ref.read(deviceNotifierProvider)?.deviceId ?? 0;
    final ipService = env.deviceIp.isNotEmpty
        ? env.deviceIp
        : (await getLanIpAddress().onError((_, __) => null)) ?? '';
    final hasInternet = (await _ref
            .read(networkStatusViewmodelProvider(NetworkType.internet).future)
            .onError((_, __) => const NetworkStatusModel(isConnected: false)))
        .isConnected;
    final isLanConnected = (await _ref
            .read(networkStatusViewmodelProvider(NetworkType.wifi).future)
            .onError((_, __) => const NetworkStatusModel(isConnected: false)))
        .isConnected;
    final printerName =
        _ref.read(configurationsNotifierProvider.select((v) => v.usedPrinter));
    final isPrinterAvailable = printerName == null
        ? false
        : await _ref
            .read(getIsPrinterAvailableProvider(printerName).future)
            .onError((_, __) => false);
    final cameraStatus =
        await _ref.read(getCameraStatusProvider.future).onError(
              (error, stackTrace) => const CameraStatusModel(
                camera: CameraModel(
                  storageDevicesSummary: '',
                  devicePropertySummary: '',
                  vendorExtensionId: '',
                  displayFormats: '',
                  serialNumber: '',
                  version: '',
                  vendorExtensionDescription: '',
                  manufacturer: '',
                  deviceCapabilities: '',
                  model: '',
                  captureFormats: '',
                ),
                connected: false,
              ),
            );

    return Right(SystemStatusModel(
      deviceId: deviceId,
      ipService: ipService,
      hasInternet: hasInternet,
      localNetwork: isLanConnected,
      hasPrinter: isPrinterAvailable,
      cameraStatus: cameraStatus.connected
          ? CameraStatus.connected
          : CameraStatus.disconnected,
      cpuUsage: await getCpuUsage(),
      memoryUsage: await getMemoryUsage(),
      diskUsage: await getDiskSpace(),
    ));
  }

  Future<Either<Failure, Null>> sendSystemStatus(
    SystemStatusModel systemStatusModel,
  ) async {
    final env = _ref.read(configurationsNotifierProvider).environment;
    final headers = await _ref.read(requiredHttpHeadersProvider.future);

    debugPrint(systemStatusModel.toJson());

    return handleHttp(
      request: () async => await http.post(
        Uri.parse('${env.bffApiUrl}/monitoring/devices'),
        headers: {
          'Accept': '*/*',
          'Content-Type': 'application/json',
          ...headers
        },
        body: systemStatusModel.toJson(),
      ),
      validate: (res) {
        if (res.statusCode < 200 || res.statusCode >= 300) {
          final resBodyMap = jsonDecode(res.body) as Map<String, dynamic>;
          return Left(ServerFailure(resBodyMap['message']));
        }
        return null;
      },
      parse: (res) => null,
    );
  }

  Future<NetworkStatusModel> getNetworkStatus(NetworkType type) async {
    final url = type == NetworkType.wifi
        ? 'http://192.168.1.1'
        : 'https://connectivitycheck.gstatic.com/generate_204';
    final start = DateTime.now();
    bool isConnected = false;

    // Client dibuat per pengecekan dan SELALU ditutup. `Future.timeout` saja hanya berhenti menunggu; koneksi yang
    // sedang tersambung (mis. ke 192.168.1.1 yang tidak ada di jaringan cabang 10.5.x.x, tertahan ±2 menit oleh OS)
    // tetap terbuka. Dipanggil tiap 5 detik, koneksi menggantung menumpuk sampai "Too many open files" dan kamera
    // dianggap putus. `client.close()` memaksa menutup koneksi yang masih menunggu.
    final client = http.Client();
    try {
      final uri = Uri.parse(url);
      final res = type == NetworkType.internet
          ? await client.get(uri).timeout(const Duration(seconds: 5))
          : await client.head(uri).timeout(const Duration(seconds: 5));
      isConnected = type == NetworkType.internet
          ? res.statusCode == 204
          : res.statusCode == 200;
    } catch (error) {
      debugPrint('[NetworkStatus] $type connectivity check failed: $error');
    } finally {
      client.close();
    }

    return NetworkStatusModel(
      isConnected: isConnected,
      latency: DateTime.now().difference(start).inMilliseconds,
    );
  }

  Future<Either<AppFailure, String>> getPrinterStatus() async {
    return const Right('Kodak Step Instant Mobile Photo Printer');
  }

  Future<Either<AppFailure, String>> getAppVersion() async {
    try {
      final version = (await PackageInfo.fromPlatform()).version;
      return Right(version);
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  String getOperatingSystemVersion() {
    return getAppOperatingSystemVersion();
  }

  Future<double> getCpuUsage() => getSystemCpuUsage();

  Future<double> getMemoryUsage() => getSystemMemoryUsage();

  /// Pemakaian disk (%) partisi data aplikasi. Sebelumnya selalu 0 (dinonaktifkan), sehingga disk penuh tidak terlihat.
  Future<double> getDiskSpace() => getSystemDiskUsage();
}
