import 'package:flutter_test/flutter_test.dart';
import 'package:papyrusphotobox/core/utils/app_event_reporter.dart';

void main() {
  test('hanya alasan berhenti yang lebih baru dari penanda yang dikirim, urut waktu', () {
    final events = newExitEvents([
      {'reason': 'LOW_MEMORY', 'timestamp': 3000, 'pss_kb': 812000},
      {'reason': 'CRASH', 'timestamp': 1000},
      {'reason': 'ANR', 'timestamp': 2000, 'description': 'Input dispatching timed out'},
    ], 1000);

    expect(events.map((e) => e['reason']), ['ANR', 'LOW_MEMORY']);
    expect(events.first['type'], 'exit');
    expect(events.first['message'], 'Input dispatching timed out');
    expect(events.last['pss_kb'], 812000);
    expect(events.last['timestamp'], '1970-01-01T00:00:03.000Z');
  });

  test('data tanpa timestamp valid diabaikan', () {
    expect(newExitEvents([{'reason': 'CRASH', 'timestamp': null}], 0), isEmpty);
  });
}
