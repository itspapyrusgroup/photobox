import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/utils/system_metrics_io.dart';

void main() {
  test('membaca Use% dari keluaran df -P (Linux)', () {
    const output = '''
Filesystem     1024-blocks      Used Available Capacity Mounted on
/dev/nvme0n1p5   203187300 165000000  28000000      86% /
''';
    expect(parseDfUsagePercent(output), 86);
  });

  test('membaca Use% dari keluaran df toybox (Android)', () {
    const output = '''
Filesystem     1K-blocks    Used Available Use% Mounted on
/dev/block/dm-48 113400000 51030000 62370000  45% /data
''';
    expect(parseDfUsagePercent(output), 45);
  });

  test('keluaran kosong/tidak dikenal menghasilkan null', () {
    expect(parseDfUsagePercent(''), isNull);
    expect(parseDfUsagePercent('Filesystem Use%\n'), isNull);
  });
}
