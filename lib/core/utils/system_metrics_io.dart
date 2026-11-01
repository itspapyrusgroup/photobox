import 'dart:io';

import 'package:system_info2/system_info2.dart';

String getOperatingSystemVersion() => Platform.operatingSystemVersion;

Future<double> getCpuUsage() async {
  if (!Platform.isLinux) return 0;

  try {
    final lines = await File('/proc/stat').readAsLines();
    final cpuLine = lines.firstWhere((line) => line.startsWith('cpu '));
    final times = cpuLine.split(RegExp(r'\s+')).skip(1).take(7).map(int.parse);
    final values = times.toList();
    final idle = values[3];
    final total = values.reduce((a, b) => a + b);
    return total == 0 ? 0 : ((total - idle) / total) * 100;
  } catch (_) {
    return 0;
  }
}

Future<double> getMemoryUsage() async {
  try {
    final totalMemory = SysInfo.getTotalPhysicalMemory();
    final freeMemory = SysInfo.getFreePhysicalMemory();
    if (totalMemory > 0) {
      return ((totalMemory - freeMemory) / totalMemory) * 100;
    }
  } catch (_) {}
  return 0;
}
