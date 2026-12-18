/// Jumlah file/socket yang sedang dibuka proses ini, dikelompokkan menurut jenis (hanya diisi bila jumlahnya tinggi).
class OpenFileSummary {
  const OpenFileSummary({required this.total, required this.byType});

  final int total;

  /// `socket`, `pipe`, `anon_inode` (epoll/eventfd/timerfd), `video` (/dev/video*), `usb` (/dev/bus/usb), `file`, `other`.
  final Map<String, int> byType;

  @override
  String toString() => 'open_files=$total $byType';
}

/// Mengelompokkan target tautan /proc/self/fd/N menjadi jenis yang mudah dibaca.
String classifyFdTarget(String target) {
  if (target.startsWith('socket:')) return 'socket';
  if (target.startsWith('pipe:')) return 'pipe';
  if (target.startsWith('anon_inode:')) return 'anon_inode';
  if (target.startsWith('/dev/video')) return 'video';
  if (target.startsWith('/dev/bus/usb')) return 'usb';
  if (target.startsWith('/')) return 'file';
  return 'other';
}
