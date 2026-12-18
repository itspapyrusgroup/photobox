import 'package:papyrusphotobox/core/utils/termination_signal_stub.dart'
    if (dart.library.io) 'package:papyrusphotobox/core/utils/termination_signal_io.dart'
    as implementation;

/// Menjalankan [onTerminate] lalu keluar ketika proses menerima SIGTERM (Linux/macOS): `systemctl stop`, restart
/// terjadwal, atau PC dimatikan. Tanpa ini, berhenti karena systemd tercatat sebagai crash (`unclean_exit`).
void handleTerminationSignal(Future<void> Function() onTerminate) =>
    implementation.handleTerminationSignal(onTerminate);
