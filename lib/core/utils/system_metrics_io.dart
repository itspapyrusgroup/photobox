import 'dart:io';

import 'package:papyrusphotobox/core/utils/open_file_summary.dart';
import 'package:system_info2/system_info2.dart';

String getOperatingSystemVersion() => Platform.operatingSystemVersion;

/// Pemakaian CPU (%) selama ~0,5 detik terakhir (Linux).
///
/// `/proc/stat` berisi waktu kumulatif SEJAK BOOT, jadi satu kali baca hanya memberi rata-rata sejak boot (angkanya
/// nyaris tidak berubah, mis. selalu 19,6%). Yang benar: selisih dua kali baca.
Future<double> getCpuUsage() async {
  if (!Platform.isLinux) return 0;

  try {
    final first = await _readCpuTimes();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final second = await _readCpuTimes();
    final idle = second.idle - first.idle;
    final total = second.total - first.total;
    if (total <= 0) return 0;
    return ((total - idle) / total * 100).clamp(0, 100).toDouble();
  } catch (_) {
    return 0;
  }
}

Future<({int idle, int total})> _readCpuTimes() async {
  final lines = await File('/proc/stat').readAsLines();
  final cpuLine = lines.firstWhere((line) => line.startsWith('cpu '));
  final values = cpuLine
      .split(RegExp(r'\s+'))
      .skip(1)
      .where((value) => value.isNotEmpty)
      .take(8)
      .map(int.parse)
      .toList();
  // user nice system idle iowait irq softirq steal; menunggu I/O dihitung menganggur.
  final idle = values[3] + (values.length > 4 ? values[4] : 0);
  return (idle: idle, total: values.reduce((a, b) => a + b));
}

/// Pemakaian memori (%) berdasarkan `MemAvailable` di `/proc/meminfo` (Linux & Android).
///
/// "Memori bebas" (`MemFree`) tidak menghitung cache berkas yang bisa langsung dipakai lagi, sehingga hampir selalu
/// terlihat 90%+ walau sistem sehat. `MemAvailable` adalah perkiraan kernel untuk memori yang benar-benar tersedia.
Future<double> getMemoryUsage() async {
  if (Platform.isLinux || Platform.isAndroid) {
    try {
      final info = await _readMemInfo();
      final total = info['MemTotal'];
      final available = info['MemAvailable'] ??
          (info['MemFree'] == null
              ? null
              : info['MemFree']! + (info['Buffers'] ?? 0) + (info['Cached'] ?? 0));
      if (total != null && total > 0 && available != null) {
        return ((total - available) / total * 100).clamp(0, 100).toDouble();
      }
    } catch (_) {}
  }
  try {
    final totalMemory = SysInfo.getTotalPhysicalMemory();
    final freeMemory = SysInfo.getFreePhysicalMemory();
    if (totalMemory > 0) {
      return ((totalMemory - freeMemory) / totalMemory) * 100;
    }
  } catch (_) {}
  return 0;
}

Future<Map<String, int>> _readMemInfo() async {
  final result = <String, int>{};
  for (final line in await File('/proc/meminfo').readAsLines()) {
    final match = RegExp(r'^(\w+):\s+(\d+)').firstMatch(line);
    if (match != null) result[match.group(1)!] = int.parse(match.group(2)!);
  }
  return result;
}

/// Pemakaian disk (%) pada partisi tempat data aplikasi/foto disimpan (Linux: folder home, Android: /data).
Future<double> getDiskUsage() async {
  final path = Platform.isAndroid
      ? '/data'
      : Platform.isLinux
          ? (Platform.environment['HOME'] ?? '/')
          : null;
  if (path == null) return 0;
  try {
    final result = await Process.run('df', ['-P', '-k', path]);
    if (result.exitCode != 0) return 0;
    return parseDfUsagePercent(result.stdout.toString()) ?? 0;
  } catch (_) {
    return 0;
  }
}

/// Mengambil persentase "Use%" dari keluaran `df -P` (baris data terakhir).
double? parseDfUsagePercent(String output) {
  final lines =
      output.split('\n').map((line) => line.trim()).where((line) => line.isNotEmpty).toList();
  if (lines.length < 2) return null;
  final match = RegExp(r'(\d+)%').firstMatch(lines.last);
  return match == null ? null : double.parse(match.group(1)!);
}

/// Jumlah file terbuka proses ini (Linux/Android). Bila di atas [classifyAbove], sekaligus dikelompokkan menurut jenis
/// supaya sumber kebocoran (socket? pipe? kamera?) terlihat dari laporan.
Future<OpenFileSummary?> getOpenFileSummary({int classifyAbove = 400}) async {
  if (!Platform.isLinux && !Platform.isAndroid) return null;
  try {
    final entries = await Directory('/proc/self/fd').list(followLinks: false).toList();
    final total = entries.length;
    if (total <= classifyAbove) {
      return OpenFileSummary(total: total, byType: const {});
    }
    final byType = <String, int>{};
    for (final entry in entries) {
      String target;
      try {
        target = await Link(entry.path).target();
      } catch (_) {
        target = '?';
      }
      final type = classifyFdTarget(target);
      byType[type] = (byType[type] ?? 0) + 1;
    }
    return OpenFileSummary(total: total, byType: byType);
  } catch (_) {
    return null;
  }
}
