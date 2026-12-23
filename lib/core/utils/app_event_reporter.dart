import 'dart:async';
import 'dart:convert';
import 'dart:ui' show AppExitResponse;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/network/app_http_client.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_notifier.dart';
import 'package:papyrusphotobox/core/utils/system_metrics.dart';
import 'package:papyrusphotobox/core/utils/termination_signal.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Mengirim error aplikasi dan alasan force close ke BFF (`POST /monitoring/app-events`), supaya penyebab
/// crash di booth bisa dibuktikan dari log server (`grep '[app-event]'`), bukan ditebak.
///
/// - Error Dart/Flutter yang tidak tertangkap dicatat saat terjadi.
/// - Di Android 11+, alasan proses berhenti sebelumnya (LOW_MEMORY, CRASH, ANR, ...) dibaca saat aplikasi
///   dibuka lagi, karena aplikasi tidak sempat melapor ketika dimatikan sistem.
/// - Event yang gagal terkirim disimpan (maksimal [maxPending]) dan dicoba lagi pada kesempatan berikutnya.
/// Instans global (diisi di `main()`), supaya bagian lain aplikasi (mis. kamera) bisa melaporkan kejadian penting.
AppEventReporter? appEventReporter;

class AppEventReporter {
  AppEventReporter(this._container);

  static const _exitChannel = MethodChannel('papyrusphotobox/app_exit');
  static const _lastExitKey = 'app_events.last_exit_timestamp';
  static const _pendingKey = 'app_events.pending';
  static const _runningKey = 'app_events.running_since';
  static const _lastAliveKey = 'app_events.last_alive';
  static const _aliveInterval = Duration(minutes: 1);
  static const _openFilesWarnThreshold = 600;
  static const maxPending = 20;
  static const maxPerSession = 30;
  static const _flushDelay = Duration(seconds: 3);
  static const _retryDelay = Duration(minutes: 1);

  final ProviderContainer _container;
  final List<Map<String, Object?>> _queue = [];
  final Set<String> _seenErrors = {};
  Timer? _flushTimer;
  bool _flushing = false;
  int _reportedThisSession = 0;
  Timer? _aliveTimer;
  AppLifecycleListener? _lifecycleListener;

  /// Memasang penangkap error global. Perilaku bawaan (mencetak error) tetap dijalankan.
  void installErrorHandlers() {
    final previousFlutterHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      previousFlutterHandler?.call(details);
      reportError(
        type: 'flutter_error',
        message: details.exceptionAsString(),
        stack: details.stack?.toString(),
      );
    };

    final previousPlatformHandler = PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (error, stack) {
      reportError(
        type: 'dart_error',
        message: error.toString(),
        stack: stack.toString(),
      );
      return previousPlatformHandler?.call(error, stack) ?? false;
    };
  }

  /// Dipanggil setelah konfigurasi termuat: kirim alasan berhenti sebelumnya dan event yang tertunda.
  Future<void> start() async {
    // Endpoint app-events belum dipakai oleh aplikasi web.
    if (kIsWeb) return;

    var exitRecords = 'tidak didukung';
    try {
      await _restorePending();
      exitRecords = '${await _queuePreviousExits()}';
    } catch (error) {
      debugPrint('[app-event] start gagal: $error');
      exitRecords = 'gagal dibaca';
      _enqueue({
        'type': 'reporter_error',
        'message': error.toString(),
        'timestamp': DateTime.now().toUtc().toIso8601String(),
      });
    }
    try {
      await _checkUncleanExit();
    } catch (error) {
      debugPrint('[app-event] cek penutupan tidak wajar gagal: $error');
    }
    // Satu event tiap aplikasi dibuka: bukti bahwa pelaporan berjalan (versi aplikasi, perangkat) walau tidak ada crash.
    _enqueue({
      'type': 'app_start',
      'message': 'catatan_berhenti_sebelumnya=$exitRecords',
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    });
    _scheduleFlush(Duration.zero);
  }

  /// Desktop (Linux/Windows/macOS) tidak punya riwayat berhenti seperti Android. Penggantinya: penanda "sedang berjalan"
  /// yang dihapus saat aplikasi ditutup dengan wajar. Bila saat dibuka penanda masih ada, aplikasi sebelumnya berhenti
  /// tidak wajar (crash, dimatikan paksa, listrik/PC mati) dan dilaporkan beserta waktu terakhir masih hidup.
  Future<void> _checkUncleanExit() async {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS) {
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final runningSince = prefs.getString(_runningKey);
    if (runningSince != null) {
      _enqueue({
        'type': 'unclean_exit',
        'reason': 'PREVIOUS_RUN_NOT_CLOSED',
        'message': 'Aplikasi sebelumnya (mulai $runningSince) tidak ditutup wajar; '
            'terakhir hidup ${prefs.getString(_lastAliveKey) ?? "tidak diketahui"}. '
            'Kemungkinan crash, dimatikan paksa, atau PC/listrik mati.',
        'timestamp': DateTime.now().toUtc().toIso8601String(),
      });
    }
    final now = DateTime.now().toUtc().toIso8601String();
    await prefs.setString(_runningKey, now);
    await prefs.setString(_lastAliveKey, now);
    _aliveTimer?.cancel();
    _aliveTimer = Timer.periodic(_aliveInterval, (_) async {
      try {
        await prefs.setString(
            _lastAliveKey, DateTime.now().toUtc().toIso8601String());
      } catch (_) {}
      await _checkOpenFiles();
    });
    _lifecycleListener ??= AppLifecycleListener(
      onExitRequested: () async {
        await markCleanExit();
        return AppExitResponse.exit;
      },
      onDetach: () => unawaited(markCleanExit()),
    );
    // Dihentikan systemd (restart terjadwal, `systemctl --user stop/restart photobox`) = berhenti wajar, bukan crash.
    handleTerminationSignal(markCleanExit);
  }

  DateTime? _lastOpenFilesWarning;

  /// Peringatan dini kebocoran file/socket: batas bawaan Linux 1024 file per proses. Bila terlampaui, semua koneksi baru
  /// gagal ("Too many open files") dan kamera dianggap putus. Dilaporkan sebelum itu terjadi, lengkap dengan jenisnya.
  Future<void> _checkOpenFiles() async {
    try {
      final summary = await getSystemOpenFileSummary();
      if (summary == null || summary.total < _openFilesWarnThreshold) return;
      final now = DateTime.now();
      final last = _lastOpenFilesWarning;
      if (last != null && now.difference(last) < const Duration(minutes: 30)) {
        return;
      }
      _lastOpenFilesWarning = now;
      _enqueue({
        'type': 'open_files_high',
        'message': '$summary',
        'timestamp': now.toUtc().toIso8601String(),
      });
    } catch (_) {}
  }

  /// Menandai aplikasi ditutup dengan wajar (penanda "sedang berjalan" dihapus).
  Future<void> markCleanExit() async {
    _aliveTimer?.cancel();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_runningKey);
    } catch (_) {}
  }

  void reportError({
    required String type,
    required String message,
    String? stack,
  }) {
    // Error yang sama (mis. overflow layout yang berulang tiap frame) cukup dilaporkan sekali per sesi.
    if (!_seenErrors.add('$type|$message')) return;
    if (_reportedThisSession >= maxPerSession) return;
    _reportedThisSession++;
    _enqueue({
      'type': type,
      'message': message,
      'stack': stack,
      'timestamp': DateTime.now().toUtc().toIso8601String(),
      'transaction_code': _activeTransactionCode(),
    });
  }

  /// Melaporkan event diagnostik umum (mis. `filter_perf` saat tap filter lambat). Tanpa
  /// deduplikasi karena nilainya berubah tiap kejadian; tetap dibatasi [maxPerSession].
  void reportEvent({
    required String type,
    required String message,
  }) {
    if (_reportedThisSession >= maxPerSession) return;
    _reportedThisSession++;
    _enqueue({
      'type': type,
      'message': message,
      'timestamp': DateTime.now().toUtc().toIso8601String(),
      'transaction_code': _activeTransactionCode(),
    });
  }

  /// Mengantrekan alasan berhenti yang belum dilaporkan; mengembalikan jumlah catatan yang dibaca dari Android
  /// (0 di Android < 11), atau -1 bila bukan Android.
  Future<int> _queuePreviousExits() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return -1;
    final raw = await _exitChannel.invokeListMethod<Map<Object?, Object?>>(
      'getExitReasons',
    );
    if (raw == null || raw.isEmpty) return 0;
    final prefs = await SharedPreferences.getInstance();
    final lastReported = prefs.getInt(_lastExitKey) ?? 0;
    final exits = newExitEvents(raw, lastReported);
    if (exits.isEmpty) return raw.length;
    // Simpan penanda lebih dulu: lebih baik satu laporan hilang daripada laporan yang sama terkirim berulang.
    await prefs.setInt(
      _lastExitKey,
      exits.map((e) => e['exit_timestamp_ms'] as int).reduce(
            (a, b) => a > b ? a : b,
          ),
    );
    for (final exit in exits) {
      _enqueue(exit..remove('exit_timestamp_ms'));
    }
    return raw.length;
  }

  void _enqueue(Map<String, Object?> event) {
    // Error handler tetap terpasang di web untuk perilaku Flutter bawaan,
    // tetapi event tidak perlu diantrekan atau dikirim ke BFF.
    if (kIsWeb) return;

    _queue.add(event);
    if (_queue.length > maxPending) {
      _queue.removeRange(0, _queue.length - maxPending);
    }
    _scheduleFlush(_flushDelay);
  }

  void _scheduleFlush(Duration delay) {
    _flushTimer?.cancel();
    _flushTimer = Timer(delay, () => unawaited(_flush()));
  }

  Future<void> _flush() async {
    if (_flushing || _queue.isEmpty) return;
    _flushing = true;
    final batch = List<Map<String, Object?>>.of(_queue);
    try {
      final env = _container.read(configurationsNotifierProvider).environment;
      if (env.bffApiUrl.isEmpty) {
        await _savePending();
        return;
      }
      final memoryUsage = await getSystemMemoryUsage().catchError((_) => -1.0);
      final headers = await _container.read(requiredHttpHeadersProvider.future);
      final body = jsonEncode({
        'device_id': _container.read(deviceNotifierProvider)?.deviceId,
        'app_version': await _appVersion(),
        'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
        'events': [
          for (final event in batch)
            {...event, if (memoryUsage >= 0) 'memory_usage': memoryUsage},
        ],
      });
      final res = await appHttp
          .post(
            Uri.parse('${env.bffApiUrl}/monitoring/app-events'),
            headers: {'Content-Type': 'application/json', ...headers},
            body: body,
          )
          .timeout(const Duration(seconds: 15));
      if (res.statusCode >= 200 && res.statusCode < 300) {
        _queue.removeRange(0, batch.length);
      } else {
        debugPrint('[app-event] kirim gagal: HTTP ${res.statusCode}');
      }
      await _savePending();
    } catch (error) {
      debugPrint('[app-event] kirim gagal: $error');
      await _savePending().catchError((_) {});
    } finally {
      _flushing = false;
      // Belum terkirim (BFF belum dikonfigurasi, jaringan putus): coba lagi nanti tanpa membanjiri server.
      if (_queue.isNotEmpty) _scheduleFlush(_retryDelay);
    }
  }

  Future<void> _savePending() async {
    final prefs = await SharedPreferences.getInstance();
    if (_queue.isEmpty) {
      await prefs.remove(_pendingKey);
    } else {
      await prefs.setString(_pendingKey, jsonEncode(_queue));
    }
  }

  Future<void> _restorePending() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_pendingKey);
    if (saved == null) return;
    try {
      final list = jsonDecode(saved);
      if (list is List) {
        _queue.insertAll(0, [
          for (final item in list)
            if (item is Map) Map<String, Object?>.from(item),
        ]);
        if (_queue.length > maxPending) {
          _queue.removeRange(0, _queue.length - maxPending);
        }
      }
    } catch (_) {
      await prefs.remove(_pendingKey);
    }
  }

  String? _activeTransactionCode() {
    try {
      final code = _container
          .read(photoboothWorkflowViewmodelProvider)
          .transaction
          .transactionCode;
      return code.isEmpty ? null : code;
    } catch (_) {
      return null;
    }
  }

  String? _version;

  Future<String?> _appVersion() async {
    if (_version != null) return _version;
    try {
      final info = await PackageInfo.fromPlatform();
      return _version = '${info.version}+${info.buildNumber}';
    } catch (_) {
      return null;
    }
  }
}

/// Mengubah daftar dari `ApplicationExitInfo` menjadi event, hanya yang lebih baru dari [lastReportedMs].
@visibleForTesting
List<Map<String, Object?>> newExitEvents(
  List<Map<Object?, Object?>> raw,
  int lastReportedMs,
) {
  final events = <Map<String, Object?>>[];
  for (final item in raw) {
    final timestamp = item['timestamp'];
    if (timestamp is! int || timestamp <= lastReportedMs) continue;
    events.add({
      'type': 'exit',
      'reason': item['reason']?.toString(),
      'message': item['description']?.toString(),
      'timestamp': DateTime.fromMillisecondsSinceEpoch(timestamp, isUtc: true)
          .toIso8601String(),
      'exit_timestamp_ms': timestamp,
      'pss_kb': item['pss_kb'],
      'rss_kb': item['rss_kb'],
    });
  }
  events.sort((a, b) =>
      (a['exit_timestamp_ms'] as int).compareTo(b['exit_timestamp_ms'] as int));
  return events;
}
