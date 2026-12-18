import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/section.dart';
import 'package:papyrusphotobox/features/editing/repositories/design_assets_sync_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _lastSyncKey = 'design_assets.last_sync';
const _kindLabels = {
  'filter': 'Filter',
  'layout': 'Layout',
  'background': 'Background (per layout)',
  'sticker': 'Stiker',
};
const _maxNamesShown = 5;

class DesignAssetsSyncSection extends ConsumerStatefulWidget {
  const DesignAssetsSyncSection({super.key});

  @override
  ConsumerState<DesignAssetsSyncSection> createState() =>
      _DesignAssetsSyncSectionState();
}

class _DesignAssetsSyncSectionState
    extends ConsumerState<DesignAssetsSyncSection> {
  bool _isSyncing = false;
  bool _isChecking = false;
  int _completed = 0;
  int _total = 0;
  DesignAssetsDiff? _diff;
  String? _checkError;
  DateTime? _lastSync;
  DesignAssetsSyncResult? _lastResult;

  bool get _busy => _isSyncing || _isChecking;

  @override
  void initState() {
    super.initState();
    _loadLastSync();
    // Periksa otomatis saat halaman dibuka, supaya terlihat apakah ada aset baru/dihapus di server.
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkUpdates());
  }

  Future<void> _loadLastSync() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_lastSyncKey);
      if (saved != null && mounted) {
        setState(() => _lastSync = DateTime.tryParse(saved)?.toLocal());
      }
    } catch (_) {}
  }

  Future<void> _checkUpdates() async {
    if (_busy || !mounted) return;
    setState(() {
      _isChecking = true;
      _checkError = null;
    });
    try {
      final diff = await DesignAssetsSyncRepository(ref).check();
      if (mounted) setState(() => _diff = diff);
    } catch (error, stackTrace) {
      debugPrint('Design asset check failed: $error\n$stackTrace');
      if (mounted) {
        setState(() => _checkError = 'Tidak dapat memeriksa pembaruan: $error');
      }
    } finally {
      if (mounted) setState(() => _isChecking = false);
    }
  }

  Future<void> _syncAssets() async {
    if (_busy) return;
    setState(() {
      _isSyncing = true;
      _completed = 0;
      _total = 0;
      _checkError = null;
    });

    try {
      final result = await DesignAssetsSyncRepository(ref).sync(
        onProgress: (completed, total) {
          if (mounted) {
            setState(() {
              _completed = completed;
              _total = total;
            });
          }
        },
      );
      final now = DateTime.now();
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_lastSyncKey, now.toUtc().toIso8601String());
      } catch (_) {}
      if (mounted) {
        setState(() {
          _lastSync = now;
          _lastResult = result;
          // Setelah sync, tablet sudah sama dengan server.
          _diff = DesignAssetsDiff(
            added: const {},
            removed: const {},
            missingFiles: 0,
            checkedAt: now,
          );
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Sync selesai: ${result.downloaded} gambar baru diunduh, '
              '${result.alreadyPresent} sudah ada.',
            ),
          ),
        );
      }
    } catch (error, stackTrace) {
      debugPrint('Design asset sync failed: $error\n$stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Asset sync failed: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSyncing = false);
    }
  }

  String _formatTime(DateTime time) {
    String two(int value) => value.toString().padLeft(2, '0');
    return '${two(time.day)}-${two(time.month)}-${time.year} '
        '${two(time.hour)}:${two(time.minute)}';
  }

  String _namesSummary(List<String> names) {
    final shown = names.take(_maxNamesShown).join(', ');
    final rest = names.length - _maxNamesShown;
    return rest > 0 ? '$shown, dan $rest lainnya' : shown;
  }

  Widget _statusCard(DesignAssetsDiff diff) {
    final style = TextStyle(fontSize: 16.h);
    final lines = <Widget>[];

    if (!diff.needsSync) {
      lines.add(Text(
        'Sudah terbaru: isi tablet sama dengan server (dicek ${_formatTime(diff.checkedAt)}).',
        style: style,
      ));
    } else {
      lines.add(Text(
        'Ada pembaruan di server. Tekan Sync assets.',
        style: style.copyWith(fontWeight: FontWeight.bold),
      ));
      for (final entry in diff.added.entries) {
        lines.add(Text(
          'Baru - ${_kindLabels[entry.key] ?? entry.key} (${entry.value.length}): '
          '${_namesSummary(entry.value)}',
          style: style,
        ));
      }
      for (final entry in diff.removed.entries) {
        lines.add(Text(
          'Dihapus di server - ${_kindLabels[entry.key] ?? entry.key} (${entry.value.length}): '
          '${_namesSummary(entry.value)}',
          style: style,
        ));
      }
      if (diff.missingFiles > 0) {
        lines.add(Text(
          '${diff.missingFiles} gambar belum tersimpan di tablet.',
          style: style,
        ));
      }
    }

    return Container(
      padding: EdgeInsets.all(12.h),
      decoration: BoxDecoration(
        color: diff.needsSync ? Colors.orange.shade50 : Colors.green.shade50,
        borderRadius: BorderRadius.circular(8.h),
        border: Border.all(
          color: diff.needsSync ? Colors.orange : Colors.green,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final line in lines)
            Padding(padding: EdgeInsets.only(bottom: 4.h), child: line),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = _total == 0 ? null : _completed / _total;
    final diff = _diff;

    return Section(
      title: 'Offline Editing Assets',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Download filters, backgrounds, and stickers to this device. '
            'Cached assets load from local storage during editing. '
            'Sync hanya mengunduh gambar yang belum ada di tablet.',
            style: TextStyle(fontSize: 16.h),
          ),
          SizedBox(height: 8.h),
          Text(
            _lastSync == null
                ? 'Terakhir sync: belum pernah'
                : 'Terakhir sync: ${_formatTime(_lastSync!)}',
            style: TextStyle(fontSize: 16.h),
          ),
          SizedBox(height: 12.h),
          if (_isChecking)
            Row(
              children: [
                SizedBox.square(
                  dimension: 18.h,
                  child: const CircularProgressIndicator(strokeWidth: 2),
                ),
                SizedBox(width: 10.h),
                Text('Memeriksa pembaruan di server...',
                    style: TextStyle(fontSize: 16.h)),
              ],
            )
          else if (_checkError != null)
            Text(_checkError!,
                style: TextStyle(fontSize: 16.h, color: Colors.red))
          else if (diff != null)
            _statusCard(diff),
          if (_lastResult != null && !_isSyncing) ...[
            SizedBox(height: 8.h),
            Text(
              'Sync terakhir: ${_lastResult!.downloaded} gambar baru diunduh, '
              '${_lastResult!.alreadyPresent} sudah ada; '
              'perubahan di server: ${_lastResult!.diff.addedCount} baru, '
              '${_lastResult!.diff.removedCount} dihapus.',
              style: TextStyle(fontSize: 16.h),
            ),
          ],
          SizedBox(height: 18.h),
          FilledButton.icon(
            onPressed: _busy ? null : _syncAssets,
            icon: _isSyncing
                ? SizedBox.square(
                    dimension: 18.h,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            label: Text(
              _isSyncing
                  ? 'Syncing assets...'
                  : (diff?.needsSync ?? false)
                      ? 'Sync assets (ada pembaruan)'
                      : 'Sync assets',
            ),
          ),
          SizedBox(height: 10.h),
          OutlinedButton.icon(
            onPressed: _busy ? null : _checkUpdates,
            icon: const Icon(Icons.refresh),
            label: const Text('Cek pembaruan'),
          ),
          if (_isSyncing) ...[
            SizedBox(height: 14.h),
            LinearProgressIndicator(value: progress),
            if (_total > 0)
              Padding(
                padding: EdgeInsets.only(top: 8.h),
                child: Text('$_completed / $_total gambar'),
              ),
          ],
        ],
      ),
    );
  }
}
