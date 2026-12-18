import 'dart:async';
import 'dart:io';

bool _installed = false;

void handleTerminationSignal(Future<void> Function() onTerminate) {
  if (_installed || !(Platform.isLinux || Platform.isMacOS)) return;
  _installed = true;
  // Mendengarkan SIGTERM menggantikan perilaku bawaan (langsung mati), jadi proses wajib keluar sendiri.
  ProcessSignal.sigterm.watch().listen((_) async {
    try {
      await onTerminate().timeout(const Duration(seconds: 3));
    } catch (_) {}
    exit(0);
  });
}
