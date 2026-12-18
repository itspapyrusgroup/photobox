import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/utils/open_file_summary.dart';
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

  test('mengelompokkan target /proc/self/fd menurut jenis', () {
    expect(classifyFdTarget('socket:[123456]'), 'socket');
    expect(classifyFdTarget('pipe:[999]'), 'pipe');
    expect(classifyFdTarget('anon_inode:[eventfd]'), 'anon_inode');
    expect(classifyFdTarget('/dev/video0'), 'video');
    expect(classifyFdTarget('/dev/bus/usb/001/005'), 'usb');
    expect(classifyFdTarget('/home/user/foto.jpg'), 'file');
    expect(classifyFdTarget('?'), 'other');
  });

  test('ringkasan file terbuka tercetak dengan jumlah dan jenis', () {
    const summary = OpenFileSummary(total: 700, byType: {'socket': 650});
    expect(summary.toString(), contains('open_files=700'));
    expect(summary.toString(), contains('socket'));
  });
}
