import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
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

/// `wifi` = server BFF terjangkau (nama lama dipertahankan agar provider tidak perlu digenerate ulang).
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
      request: () async => await appHttp.post(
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

  /// [NetworkType.wifi]: apakah server BFF (Local Server cabang atau VPS, sesuai `bffApiUrl`) terjangkau. Dulu ini
  /// memeriksa `http://192.168.1.1` yang tidak ada di jaringan cabang (10.5.x.x), sehingga selalu "Disconnected" dan
  /// koneksinya menggantung. [NetworkType.internet]: apakah internet terjangkau.
  Future<NetworkStatusModel> getNetworkStatus(NetworkType type) async {
    final start = DateTime.now();
    bool isConnected = false;

    try {
      if (type == NetworkType.internet) {
        if (kIsWeb) {
          // Browsers cannot read the cross-origin generate_204 response unless
          // that service opts into CORS. Check the BFF used by the web flow.
          final bffApiUrl =
              _ref.read(configurationsNotifierProvider).environment.bffApiUrl;
          if (bffApiUrl.isNotEmpty) {
            final res = await appHttp
                .head(Uri.parse(bffApiUrl))
                .timeout(const Duration(seconds: 5));
            isConnected = res.statusCode < 500;
          }
        } else {
          final res = await appHttp
              .get(
                Uri.parse(
                  'https://connectivitycheck.gstatic.com/generate_204',
                ),
              )
              .timeout(const Duration(seconds: 5));
          isConnected = res.statusCode == 204;
        }
      } else {
        final bffApiUrl =
            _ref.read(configurationsNotifierProvider).environment.bffApiUrl;
        if (bffApiUrl.isNotEmpty) {
          // HEAD ke alamat dasar BFF tanpa kredensial: tidak memicu introspect/log AUTH-BYPASS di BFF. Respons HTTP
          // apa pun di bawah 500 berarti server hidup dan terjangkau; 5xx (mis. 502 dari nginx) berarti BFF mati.
          final res = await appHttp
              .head(Uri.parse(bffApiUrl))
              .timeout(const Duration(seconds: 5));
          isConnected = res.statusCode < 500;
        }
      }
    } catch (error) {
      // `appHttp` menutup socket yang gagal tersambung (batas waktu sambung di tingkat socket), jadi pengecekan yang
      // gagal berulang kali tidak lagi menumpuk koneksi.
      debugPrint('[NetworkStatus] $type connectivity check failed: $error');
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
