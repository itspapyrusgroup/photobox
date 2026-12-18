import 'package:papyrusphotobox/core/utils/open_file_summary.dart';
import 'system_metrics_stub.dart'
    if (dart.library.io) 'system_metrics_io.dart' as implementation;

String getAppOperatingSystemVersion() =>
    implementation.getOperatingSystemVersion();

Future<double> getSystemCpuUsage() => implementation.getCpuUsage();

Future<double> getSystemMemoryUsage() => implementation.getMemoryUsage();

Future<double> getSystemDiskUsage() => implementation.getDiskUsage();

Future<OpenFileSummary?> getSystemOpenFileSummary() =>
    implementation.getOpenFileSummary();
