import 'package:papyrusphotobox/core/utils/open_file_summary.dart';

String getOperatingSystemVersion() => 'Web browser';

Future<double> getCpuUsage() async => 0;

Future<double> getMemoryUsage() async => 0;

Future<double> getDiskUsage() async => 0;

double? parseDfUsagePercent(String output) => null;

Future<OpenFileSummary?> getOpenFileSummary({int classifyAbove = 400}) async => null;
